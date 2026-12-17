import { describe, it, expect, beforeEach, afterEach, vi } from 'vitest';

vi.mock('server-only', () => ({}));

import type { Db } from '../lib/db';
import { makeDb, makeUser } from './helpers';
import { ANNOUNCEMENTS, announcementMessage, announcementStats, sendAnnouncementBatch } from '../lib/announcements';
import { TelegramError } from '../lib/telegram';
import { getProfile } from '../lib/repo/users';

let db: Db;
const calls: any[] = [];
const tg = vi.fn(async (_m: string, p: any) => { calls.push(p); return {}; });

beforeEach(async () => {
  db = await makeDb();
  calls.length = 0;
  tg.mockClear();
  process.env.NEXT_PUBLIC_SITE_URL = 'https://example.test';
});
afterEach(async () => { await db.close(); });

const a = ANNOUNCEMENTS[0];

describe('анонс в Telegram', () => {
  it('текст на языке человека, кнопка ведёт в профиль', () => {
    expect(announcementMessage(a, 'ru').text).toContain('+30 дней');
    expect(announcementMessage(a, 'hy').text).toContain('+30 օր');
    expect(announcementMessage(a, 'zh').text).toContain('+30 天');
    expect(announcementMessage(a, 'ru').reply_markup!.inline_keyboard[0][0]).toMatchObject({ text: 'Пригласить друга', url: 'https://example.test/profile' });
    expect(announcementMessage(a, 'zh').reply_markup!.inline_keyboard[0][0].text).toBe('邀请好友');
  });

  it('каждому один раз; выключившим рассылку и заблокированным не шлём; повторный запуск ничего не добавляет', async () => {
    const u1 = await makeUser();
    const u2 = await makeUser();
    const off = await makeUser();
    const blocked = await makeUser();
    await db.query(`update profiles set trans_lang = 'hy' where id = $1`, [u2.id]);
    await db.query(`update profiles set notify = false where id = $1`, [off.id]);
    await db.query(`update profiles set blocked_at = now() where id = $1`, [blocked.id]);

    const before = await announcementStats(a.key);
    expect(before).toMatchObject({ total: 2, delivered: 0, remaining: 2 });
    const r = await sendAnnouncementBatch(a, { tg, delayMs: 0 });
    expect(r).toMatchObject({ sent: 2, blocked: 0, failed: 0, remaining: 0 });
    expect(calls.map((c) => c.chat_id).sort()).toEqual([u1.telegram_id, u2.telegram_id].sort());
    expect(calls.find((c) => c.chat_id === u2.telegram_id).text).toContain('Հրավիրեք');
    calls.length = 0;
    expect((await sendAnnouncementBatch(a, { tg, delayMs: 0 })).picked).toBe(0);
    expect(calls).toHaveLength(0);
  });

  it('порциями: limit ограничивает, остальным уходит следующей порцией', async () => {
    for (let i = 0; i < 3; i++) await makeUser();
    const r1 = await sendAnnouncementBatch(a, { tg, delayMs: 0, limit: 2 });
    expect(r1).toMatchObject({ sent: 2, remaining: 1 });
    const r2 = await sendAnnouncementBatch(a, { tg, delayMs: 0, limit: 2 });
    expect(r2).toMatchObject({ sent: 1, remaining: 0 });
  });

  it('заблокировал бота — отключаем рассылку; другой сбой — можно повторить', async () => {
    const b = await makeUser();
    const f = await makeUser();
    const flaky = vi.fn(async (_m: string, p: any) => {
      if (p.chat_id === b.telegram_id) throw new TelegramError(403, 'blocked');
      if (p.chat_id === f.telegram_id) throw new TelegramError(500, 'oops');
      return {};
    });
    const r = await sendAnnouncementBatch(a, { tg: flaky, delayMs: 0 });
    expect(r).toMatchObject({ sent: 0, blocked: 1, failed: 1 });
    expect((await getProfile(b.id))!.notify).toBe(false);
    expect((await announcementStats(a.key)).remaining).toBe(1); // сбойного можно повторить
  });
});
