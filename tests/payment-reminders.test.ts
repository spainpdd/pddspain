import { describe, it, expect, beforeEach, afterEach, vi } from 'vitest';

vi.mock('server-only', () => ({}));

import type { Db } from '../lib/db';
import { makeDb, makeUser } from './helpers';
import { handleUpdate, sendPaymentReminders, paymentReminderMessage } from '../lib/bot';
import { TelegramError } from '../lib/telegram';
import { createOrder, getOrder, markOrderPaid, listReminderCandidates } from '../lib/repo/prodamus';
import { listPayments } from '../lib/repo/admin-stats';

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
  process.env.ADMIN_TELEGRAM_IDS = '777001,777002';
});
afterEach(async () => {
  delete process.env.ADMIN_TELEGRAM_IDS;
  await db.close();
});

/** Создаёт неоплаченный заказ, «состаренный» на hoursAgo часов */
async function pending(userId: string, hoursAgo: number, opts: { test?: boolean } = {}) {
  const id = await createOrder({ userId, kopecks: 490000, plan: 'd100', days: 100, isTest: !!opts.test });
  await db.query(`update prodamus_orders set created_at = now() - make_interval(hours => $2::int) where order_id = $1::bigint`, [id, hoursAgo]);
  return id;
}

describe('напоминание о неоплаченном заказе', () => {
  it('шлёт одно сообщение с кнопками «вернуться к оплате» и «нужна помощь», по заказу — один раз', async () => {
    const u = await makeUser();
    const id = await pending(u.id, 5);
    const r = await sendPaymentReminders(tg, 0);
    expect(r).toMatchObject({ candidates: 1, sent: 1, blocked: 0, failed: 0 });
    expect(calls).toHaveLength(1);
    expect(calls[0].payload.chat_id).toBe(u.telegram_id);
    expect(calls[0].payload.text).toContain('Нужна ли помощь с оплатой');
    const row = calls[0].payload.reply_markup.inline_keyboard[0];
    expect(row[0]).toMatchObject({ url: 'https://example.test/pay' });
    expect(row[1]).toMatchObject({ callback_data: `h:${id}` });
    expect((await getOrder(id)) && (await db.query('select reminder_result from prodamus_orders where order_id = $1::bigint', [id]))[0]).toEqual({ reminder_result: 'sent' });
    // повторный запуск (крон, ручной вызов) ничего не дублирует
    calls.length = 0;
    expect((await sendPaymentReminders(tg, 0)).candidates).toBe(0);
    expect(calls).toHaveLength(0);
  });

  it('не трогает слишком свежие и слишком старые заказы', async () => {
    const a = await makeUser();
    const b = await makeUser();
    await pending(a.id, 0);   // только что создан — человек ещё платит
    await pending(b.id, 60);  // старше 48 часов — напоминание уже не к месту
    expect(await listReminderCandidates()).toEqual([]);
  });

  it('не пишет оплатившим, тем, у кого есть доступ, заблокированным, отписанным и администраторам; тестовые заказы пропускает', async () => {
    const paid = await makeUser();
    const active = await makeUser();
    const blocked = await makeUser();
    const muted = await makeUser();
    const admin = await makeUser();
    const tester = await makeUser();
    const ok = await makeUser();

    const o1 = await pending(paid.id, 5);
    await markOrderPaid(o1);
    await db.query(`update prodamus_orders set paid_at = now() where order_id = $1::bigint`, [o1]);
    await pending(active.id, 5);
    await db.query(`update profiles set access_until = now() + interval '10 days' where id = $1`, [active.id]);
    await pending(blocked.id, 5);
    await db.query(`update profiles set blocked_at = now() where id = $1`, [blocked.id]);
    await pending(muted.id, 5);
    await db.query(`update profiles set notify = false where id = $1`, [muted.id]);
    await pending(admin.id, 5);
    await db.query(`update profiles set is_admin = true where id = $1`, [admin.id]);
    await pending(tester.id, 5, { test: true });
    await pending(ok.id, 5);

    const list = await listReminderCandidates();
    expect(list.map((c) => c.user_id)).toEqual([ok.id]);
  });

  it('если человек потом всё-таки оплатил другой заказ — напоминания нет', async () => {
    const u = await makeUser();
    await pending(u.id, 10);
    const second = await pending(u.id, 6);
    await markOrderPaid(second);
    await db.query(`update prodamus_orders set paid_at = now() - interval '5 hours' where order_id = $1::bigint`, [second]);
    expect(await listReminderCandidates()).toEqual([]);
  });

  it('несколько неоплаченных заказов одного человека — одно напоминание, и не чаще раза в неделю', async () => {
    const u = await makeUser();
    await pending(u.id, 20);
    await pending(u.id, 6);
    const r = await sendPaymentReminders(tg, 0);
    expect(r.sent).toBe(1);
    // новый заказ на следующий день: неделя ещё не прошла
    await pending(u.id, 3);
    expect((await listReminderCandidates())).toEqual([]);
    // через 8 дней можно снова
    await db.query(`update prodamus_orders set reminder_sent_at = now() - interval '8 days' where reminder_sent_at is not null`);
    expect((await listReminderCandidates()).map((c) => c.user_id)).toEqual([u.id]);
  });

  it('бот заблокирован: фиксируем, повторно не пытаемся; прочие сбои не роняют остальных', async () => {
    const a = await makeUser();
    const b = await makeUser();
    const ida = await pending(a.id, 5);
    await pending(b.id, 5);
    const failing = vi.fn(async (_m: string, p: any) => {
      if (p.chat_id === a.telegram_id) throw new TelegramError(403, 'Forbidden: bot was blocked by the user');
      return {};
    });
    const r = await sendPaymentReminders(failing, 0);
    expect(r).toMatchObject({ candidates: 2, sent: 1, blocked: 1, failed: 0 });
    expect((await db.query('select reminder_result from prodamus_orders where order_id = $1::bigint', [ida]))[0]).toEqual({ reminder_result: 'blocked' });
    expect((await sendPaymentReminders(failing, 0)).candidates).toBe(0);
  });

  it('армянский пользователь получает текст на армянском; без https кнопка оплаты не добавляется', () => {
    const m = paymentReminderMessage('hy', '10050', 'Ани');
    expect(m.text).toContain('Օգնության կարիք');
    expect(m.reply_markup.inline_keyboard[0][1].callback_data).toBe('h:10050');
    process.env.NEXT_PUBLIC_SITE_URL = 'http://localhost:3000';
    const m2 = paymentReminderMessage('ru', '10050', null);
    expect(m2.reply_markup.inline_keyboard[0]).toHaveLength(1);
  });

  it('«Нужна помощь»: человеку подтверждение, администраторам — сообщение с заказом и ссылкой на чат; чужой заказ не принимается', async () => {
    const u = await makeUser();
    const other = await makeUser();
    const id = await pending(u.id, 5);
    const cb = (fromId: number, orderId: string) => ({ callback_query: { id: 'cb1', data: `h:${orderId}`, from: { id: fromId }, message: { message_id: 9, chat: { id: fromId } } } });

    await handleUpdate(cb(other.telegram_id, id), tg); // чужой заказ
    expect(calls.some((c) => c.method === 'sendMessage')).toBe(false);
    expect((await db.query('select help_requested_at from prodamus_orders where order_id = $1::bigint', [id]))[0].help_requested_at).toBeNull();

    calls.length = 0;
    await handleUpdate(cb(u.telegram_id, id), tg);
    const sent = calls.filter((c) => c.method === 'sendMessage');
    expect(sent.map((c) => c.payload.chat_id).sort()).toEqual([777001, 777002, u.telegram_id].sort());
    const adminMsg = sent.find((c) => c.payload.chat_id === 777001)!.payload.text as string;
    expect(adminMsg).toContain(`Заказ №${id}`);
    expect(adminMsg).toContain(`tg://user?id=${u.telegram_id}`);
    expect((await db.query('select help_requested_at from prodamus_orders where order_id = $1::bigint', [id]))[0].help_requested_at).not.toBeNull();
  });

  it('админка видит статус напоминания и фильтр «Просят помощь»', async () => {
    const u = await makeUser();
    const id = await pending(u.id, 5);
    await sendPaymentReminders(tg, 0);
    await handleUpdate({ callback_query: { id: 'c', data: `h:${id}`, from: { id: u.telegram_id }, message: { message_id: 1, chat: { id: u.telegram_id } } } }, tg);
    const all = await listPayments({ filter: 'all' });
    expect(all.rows[0]).toMatchObject({ reminder_result: 'sent' });
    expect(all.rows[0].help_requested_at).not.toBeNull();
    expect((await listPayments({ filter: 'help' })).total).toBe(1);
  });
});
