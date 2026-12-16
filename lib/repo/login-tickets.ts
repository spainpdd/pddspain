/**
 * Тикеты для входа через Telegram-бота напрямую (без Login Widget).
 * См. supabase/migrations/003_login_tickets.sql.
 */
import crypto from 'node:crypto';
import { getDb } from '../db';
import { getProfileByTelegramId } from './users';

export const LOGIN_TICKET_TTL_SEC = 600; // 10 минут

export type LoginTicketStatus = 'pending' | 'confirmed' | 'expired';

export interface LoginTicket {
  token: string;
  status: 'pending' | 'confirmed';
  telegram_id: number | null;
}

/** Создаёт новый тикет и возвращает его токен (URL-safe, годится для /start-payload Telegram: [A-Za-z0-9_-], ≤64 симв.) */
export async function createLoginTicket(refCode: string | null = null, lang: string | null = null): Promise<string> {
  const token = crypto.randomBytes(16).toString('base64url');
  const db = await getDb();
  await db.query(
    `insert into login_tickets (token, expires_at, ref_code, lang) values ($1, now() + ($2 || ' seconds')::interval, $3, $4)`,
    [token, LOGIN_TICKET_TTL_SEC, refCode, lang],
  );
  return token;
}

/** Язык лендинга, с которого человек начал вход */
export async function getTicketLang(token: string): Promise<string | null> {
  const db = await getDb();
  const r = await db.query<{ lang: string | null }>('select lang from login_tickets where token = $1', [token]);
  return r[0]?.lang ?? null;
}

/** Реферальный код, с которым создан тикет (человек пришёл по приглашению) */
export async function getTicketRefCode(token: string): Promise<string | null> {
  const db = await getDb();
  const r = await db.query<{ ref_code: string | null }>('select ref_code from login_tickets where token = $1', [token]);
  return r[0]?.ref_code ?? null;
}

/** Вызывается ботом при /start login_<token>. Возвращает true, если тикет найден, ещё не подтверждён и не истёк. */
export async function confirmLoginTicket(token: string, telegramId: number): Promise<boolean> {
  const db = await getDb();
  const rows = await db.query(
    `update login_tickets set status = 'confirmed', telegram_id = $2, confirmed_at = now()
     where token = $1 and status = 'pending' and expires_at > now()
     returning token`,
    [token, telegramId],
  );
  return rows.length > 0;
}

/** Для поллинга со страницы входа. Возвращает null для неизвестного токена — не отличаем от истёкшего, чтобы не давать лишней информации. */
export async function getLoginTicket(token: string): Promise<LoginTicket | null> {
  const db = await getDb();
  const rows = await db.query<{ token: string; status: string; telegram_id: number | null }>(
    `select token, status, telegram_id from login_tickets where token = $1 and expires_at > now()`,
    [token],
  );
  const r = rows[0];
  if (!r) return null;
  return { token: r.token, status: r.status as 'pending' | 'confirmed', telegram_id: r.telegram_id };
}

/**
 * Подтверждён ли тикет и чей он: возвращает id профиля для выдачи сессии, иначе статус.
 * Используется и поллингом со страницы входа, и «магической» ссылкой из кнопки бота.
 */
export async function resolveLoginTicket(token: string): Promise<{ status: 'confirmed'; profileId: string } | { status: 'pending' | 'expired' }> {
  const ticket = await getLoginTicket(token);
  if (!ticket) return { status: 'expired' };
  if (ticket.status !== 'confirmed' || !ticket.telegram_id) return { status: 'pending' };
  const profile = await getProfileByTelegramId(ticket.telegram_id);
  if (!profile) return { status: 'pending' }; // защитный случай: не должен произойти
  return { status: 'confirmed', profileId: profile.id };
}
