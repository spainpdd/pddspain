import { describe, it, expect, beforeEach, afterEach, vi } from 'vitest';

vi.mock('server-only', () => ({}));

import type { Db } from '../lib/db';
import { makeDb, makeUser } from './helpers';
import { handleUpdate, sendExpiryReminders, expiryReminderMessage } from '../lib/bot';
import { TelegramError } from '../lib/telegram';
import { createOrder, getOrder } from '../lib/repo/prodamus';
import { getProfile, upsertTelegramUser } from '../lib/repo/users';
import { attachReferral, ensureReferralCode, grantReferralReward, referralStats, normalizeRefCode } from '../lib/repo/referrals';
import { createLoginTicket } from '../lib/repo/login-tickets';
import { adminRefundOrder } from '../lib/repo/refunds';
import { listPayments, paymentsOverview } from '../lib/repo/admin-stats';
import { listAudit } from '../lib/repo/admin-users';
import { ValidationError } from '../lib/repo/admin';
import { signPayload, nestPairs } from '../lib/prodamus';

let db: Db;
const calls: { method: string; payload: any }[] = [];
const tg = vi.fn(async (method: string, payload: any) => {
  calls.push({ method, payload });
  return {};
});

beforeEach(async () => {
  db = await makeDb();
  calls.length = 0;
  tg.mockClear();
  process.env.NEXT_PUBLIC_SITE_URL = 'https://example.test';
});
afterEach(async () => {
  await db.close();
});

const setUntil = (id: string, interval: string) => db.query(`update profiles set access_until = now() + $2::interval where id = $1`, [id, interval]);

describe('напоминания об окончании доступа', () => {
  it('за 3 дня до конца — одно сообщение с кнопкой «Продлить», повторный запуск не дублирует', async () => {
    const u = await makeUser();
    await setUntil(u.id, '2 days 20 hours');
    const r = await sendExpiryReminders(tg, 0);
    expect(r).toMatchObject({ candidates: 1, sent: 1 });
    expect(calls[0].payload.chat_id).toBe(u.telegram_id);
    expect(calls[0].payload.text).toContain('заканчивается');
    expect(calls[0].payload.reply_markup.inline_keyboard[0][0]).toMatchObject({ url: 'https://example.test/pay' });
    calls.length = 0;
    expect((await sendExpiryReminders(tg, 0)).candidates).toBe(0);
    expect(calls).toHaveLength(0);
  });

  it('далёкий конец доступа и безлимит не беспокоим; через сутки после конца — «доступ закончился»', async () => {
    const far = await makeUser();
    const life = await makeUser();
    const ended = await makeUser();
    const longAgo = await makeUser();
    await setUntil(far.id, '30 days');
    await setUntil(life.id, '36500 days');
    await setUntil(ended.id, '-30 hours');
    await setUntil(longAgo.id, '-20 days');
    const r = await sendExpiryReminders(tg, 0);
    expect(r.sent).toBe(1);
    expect(calls[0].payload.chat_id).toBe(ended.telegram_id);
    expect(calls[0].payload.text).toContain('закончился');
  });

  it('после продления дата другая — следующий срок снова получает напоминание', async () => {
    const u = await makeUser();
    await setUntil(u.id, '2 days');
    await sendExpiryReminders(tg, 0);
    await setUntil(u.id, '2 days 1 hour'); // продлили чуть-чуть и снова подходит к концу
    calls.length = 0;
    expect((await sendExpiryReminders(tg, 0)).sent).toBe(1);
  });

  it('не пишет отключившим рассылку, заблокированным, сдавшим экзамен и админам', async () => {
    const a = await makeUser();
    const b = await makeUser();
    const c = await makeUser();
    const d = await makeUser();
    for (const u of [a, b, c, d]) await setUntil(u.id, '1 day');
    await db.query('update profiles set notify = false where id = $1', [a.id]);
    await db.query('update profiles set blocked_at = now() where id = $1', [b.id]);
    await db.query('update profiles set exam_passed_at = now() where id = $1', [c.id]);
    await db.query('update profiles set is_admin = true where id = $1', [d.id]);
    expect((await sendExpiryReminders(tg, 0)).candidates).toBe(0);
  });

  it('заблокировавшему бота — blocked, остальным письма идут дальше; тексты на ru, hy и zh', async () => {
    const a = await makeUser();
    const b = await makeUser();
    await setUntil(a.id, '1 day');
    await setUntil(b.id, '1 day');
    const blockOnce = vi.fn(async (_m: string, p: any) => {
      if (p.chat_id === a.telegram_id) throw new TelegramError(403, 'Forbidden: bot was blocked by the user');
      return {};
    });
    expect(await sendExpiryReminders(blockOnce, 0)).toMatchObject({ candidates: 2, sent: 1, blocked: 1 });
    const base = { kind: 'soon' as const, display_name: 'Ann', access_until: new Date(Date.now() + 86_400_000).toISOString() };
    expect(expiryReminderMessage({ ...base, trans_lang: 'ru' }).text).toContain('Ann');
    expect(expiryReminderMessage({ ...base, trans_lang: 'hy' }).text).toContain('Ձեր');
    expect(expiryReminderMessage({ ...base, trans_lang: 'zh' }).text).toContain('续费');
  });
});

describe('реферальная программа', () => {
  it('код создаётся один раз и нормализуется', async () => {
    const u = await makeUser();
    const code = await ensureReferralCode(u.id);
    expect(code).toMatch(/^[a-z0-9]{8}$/);
    expect(await ensureReferralCode(u.id)).toBe(code);
    expect(normalizeRefCode(code.toUpperCase())).toBe(code);
    expect(normalizeRefCode('x')).toBeNull();
    expect(normalizeRefCode("a'; drop table profiles;--")).toBeNull();
  });

  it('привязка: не к себе, не дважды, не после покупки, несуществующий код — нет', async () => {
    const inviter = await makeUser();
    const code = await ensureReferralCode(inviter.id);
    const friend = await makeUser();
    expect(await attachReferral(inviter.id, code)).toBe(false);
    expect(await attachReferral(friend.id, 'zzzzzzzz')).toBe(false);
    expect(await attachReferral(friend.id, code)).toBe(true);
    const other = await makeUser();
    const code2 = await ensureReferralCode(other.id);
    expect(await attachReferral(friend.id, code2)).toBe(false); // уже привязан
    const buyer = await makeUser();
    await db.query(`insert into payments (user_id, stripe_session_id, amount_cents, days_granted) values ($1, 'x1', 100, 7)`, [buyer.id]);
    expect(await attachReferral(buyer.id, code)).toBe(false);
  });

  it('+30 дней пригласившему за первую покупку приглашённого — один раз', async () => {
    const inviter = await makeUser();
    const friend = await makeUser();
    await attachReferral(friend.id, await ensureReferralCode(inviter.id));
    await setUntil(inviter.id, '10 days');
    const r = await grantReferralReward(friend.id, '10001');
    expect(r).toMatchObject({ referrerId: inviter.id, days: 30 });
    const days = Math.round((new Date((await getProfile(inviter.id))!.access_until!).getTime() - Date.now()) / 86_400_000);
    expect(days).toBe(40);
    expect(await grantReferralReward(friend.id, '10002')).toBeNull(); // вторая покупка награды не даёт
    expect(await referralStats(inviter.id)).toEqual({ invited: 1, bought: 1, daysEarned: 30 });
  });

  it('безлимитному пригласившему дни не прибавляются, а без приглашения награды нет', async () => {
    const inviter = await makeUser();
    const friend = await makeUser();
    await attachReferral(friend.id, await ensureReferralCode(inviter.id));
    await setUntil(inviter.id, '36500 days');
    const before = (await getProfile(inviter.id))!.access_until;
    expect(await grantReferralReward(friend.id, '1')).toMatchObject({ days: 0 });
    expect((await getProfile(inviter.id))!.access_until).toBe(before);
    expect(await grantReferralReward((await makeUser()).id, '2')).toBeNull();
  });

  it('вебхук оплаты начисляет награду (не за тестовую оплату) и уведомляет пригласившего', async () => {
    const { processProdamusWebhook } = await import('../lib/prodamus-pay');
    const inviter = await makeUser();
    const friend = await makeUser();
    await attachReferral(friend.id, await ensureReferralCode(inviter.id));
    const id = await createOrder({ userId: friend.id, kopecks: 100000, isTest: false, plan: 'week', days: 7 });
    const data = nestPairs(Object.entries({ order_id: '555', order_num: id, sum: '1000.00', payment_status: 'success', payment_type: 'card' }));
    const refNotify = vi.fn(async (_r: unknown) => {});
    const res = await processProdamusWebhook(data, signPayload(data, 's'), { secrets: ['s'], testMode: false }, async () => {}, async () => {}, refNotify);
    expect(res.status).toBe(200);
    expect(refNotify).toHaveBeenCalledTimes(1);
    expect(refNotify.mock.calls[0][0]).toMatchObject({ referrerTelegramId: inviter.telegram_id, days: 30 });
    await processProdamusWebhook(data, signPayload(data, 's'), { secrets: ['s'], testMode: false }, async () => {}, async () => {}, refNotify);
    expect(refNotify).toHaveBeenCalledTimes(1);
  });

  it('бот: /start ref_<код> привязывает нового человека; вход по тикету с кодом и языком лендинга', async () => {
    const inviter = await makeUser();
    const code = await ensureReferralCode(inviter.id);
    await handleUpdate({ message: { chat: { id: 9001, type: 'private' }, from: { id: 9001, first_name: 'Новый' }, text: `/start ref_${code}` } } as any, tg);
    const p1 = (await db.query('select referred_by from profiles where telegram_id = 9001'))[0];
    expect(p1.referred_by).toBe(inviter.id);

    const token = await createLoginTicket(code, 'hy');
    await handleUpdate({ message: { chat: { id: 9002, type: 'private' }, from: { id: 9002, first_name: 'Через сайт' }, text: `/start login_${token}` } } as any, tg);
    const p2 = (await db.query('select referred_by, trans_lang from profiles where telegram_id = 9002'))[0];
    expect(p2).toMatchObject({ referred_by: inviter.id, trans_lang: 'hy' });
  });

  it('язык лендинга не меняет язык уже существующего аккаунта', async () => {
    const old = await upsertTelegramUser({ id: 9100, first_name: 'Старый' });
    await db.query(`update profiles set created_at = now() - interval '5 days', trans_lang = 'ru' where id = $1`, [old.id]);
    const token = await createLoginTicket(null, 'zh');
    await handleUpdate({ message: { chat: { id: 9100, type: 'private' }, from: { id: 9100, first_name: 'Старый' }, text: `/start login_${token}` } } as any, tg);
    expect((await getProfile(old.id))!.trans_lang).toBe('ru');
  });
});

describe('возврат по заказу', () => {
  async function paid(userId: string, days = 100) {
    const id = await createOrder({ userId, kopecks: 490000, isTest: false, plan: 'd100', days });
    await db.query(`update prodamus_orders set status = 'paid', paid_at = now() where order_id = $1::bigint`, [id]);
    return id;
  }

  it('снимает дни этого заказа, фиксирует возврат и пишет в журнал; повторно нельзя', async () => {
    const admin = await upsertTelegramUser({ id: 1, first_name: 'Boss' });
    await db.query('update profiles set is_admin = true where id = $1', [admin.id]);
    const u = await makeUser();
    const id = await paid(u.id);
    await setUntil(u.id, '130 days'); // 100 за этот заказ + 30 от другого
    const r = await adminRefundOrder({ ...admin, is_admin: true }, id, { removeDays: true, reason: 'просил' });
    expect(r.daysRemoved).toBe(100);
    const left = Math.round((new Date((await getProfile(u.id))!.access_until!).getTime() - Date.now()) / 86_400_000);
    expect(left).toBe(30);
    expect(await db.query('select refunded_at, refund_days_removed from prodamus_orders where order_id = $1::bigint', [id])).toMatchObject([{ refund_days_removed: 100 }]);
    await expect(adminRefundOrder(admin, id, { removeDays: true })).rejects.toBeInstanceOf(ValidationError);
    const audit = await listAudit({ action: 'refund_order' });
    expect(audit.rows).toHaveLength(1);
    expect(audit.rows[0].details).toMatchObject({ order: id, days_removed: 100, reason: 'просил' });
  });

  it('доступ не уходит в прошлое, «без снятия дней» ничего не трогает, неоплаченный и чужой номер — ошибка', async () => {
    const admin = await upsertTelegramUser({ id: 1, first_name: 'Boss' });
    const u = await makeUser();
    const id = await paid(u.id, 100);
    await setUntil(u.id, '20 days'); // дней осталось меньше, чем в заказе
    await adminRefundOrder(admin, id, { removeDays: true });
    const msLeft = new Date((await getProfile(u.id))!.access_until!).getTime() - Date.now();
    expect(msLeft).toBeLessThan(5_000);

    const u2 = await makeUser();
    const id2 = await paid(u2.id);
    await setUntil(u2.id, '50 days');
    const before = (await getProfile(u2.id))!.access_until;
    await adminRefundOrder(admin, id2, { removeDays: false });
    expect((await getProfile(u2.id))!.access_until).toBe(before);

    const pendingId = await createOrder({ userId: u.id, kopecks: 100, isTest: false });
    await expect(adminRefundOrder(admin, pendingId, { removeDays: true })).rejects.toBeInstanceOf(ValidationError);
    await expect(adminRefundOrder(admin, '99999999', { removeDays: true })).rejects.toBeInstanceOf(ValidationError);
    await expect(adminRefundOrder(admin, 'abc', { removeDays: true })).rejects.toBeInstanceOf(ValidationError);
  });

  it('возвращённый заказ не входит в выручку, есть фильтр «Возвраты» и поиск по номеру и имени', async () => {
    const admin = await upsertTelegramUser({ id: 1, first_name: 'Boss' });
    const ann = await upsertTelegramUser({ id: 55, first_name: 'Анна', username: 'anna_k' });
    const id1 = await paid(ann.id);
    const id2 = await paid(ann.id);
    expect((await paymentsOverview()).paid_count).toBe(2);
    await adminRefundOrder(admin, id1, { removeDays: false });
    expect((await paymentsOverview()).paid_count).toBe(1);
    expect((await listPayments({ filter: 'refunded' })).rows.map((r) => r.ref)).toEqual([id1]);
    expect((await listPayments({ q: id2 })).rows.map((r) => r.ref)).toEqual([id2]);
    expect((await listPayments({ q: '@anna_k' })).total).toBe(2);
    expect((await listPayments({ q: 'Анн' })).total).toBe(2);
    expect((await listPayments({ q: 'нет такого' })).total).toBe(0);
    expect((await getOrder(id1))).toBeTruthy();
  });
});
