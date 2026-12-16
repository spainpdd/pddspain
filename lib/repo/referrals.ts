import crypto from 'node:crypto';
import { getDb } from '../db';

/** Сколько дней получает пригласивший, когда приглашённый впервые что-то купил */
export const REFERRAL_REWARD_DAYS = 30;

const ALPHABET = 'abcdefghjkmnpqrstuvwxyz23456789'; // без похожих символов (0/o, 1/l/i)
export const REFERRAL_CODE_RE = /^[a-z0-9]{6,12}$/;

export const normalizeRefCode = (x: unknown): string | null => {
  const s = String(x ?? '').trim().toLowerCase();
  return REFERRAL_CODE_RE.test(s) ? s : null;
};

function randomCode(len = 8) {
  const bytes = crypto.randomBytes(len);
  let out = '';
  for (let i = 0; i < len; i++) out += ALPHABET[bytes[i] % ALPHABET.length];
  return out;
}

/** Код пользователя; создаётся при первом обращении */
export async function ensureReferralCode(userId: string): Promise<string> {
  const db = await getDb();
  const cur = (await db.query<{ referral_code: string | null }>('select referral_code from profiles where id = $1', [userId]))[0];
  if (cur?.referral_code) return cur.referral_code;
  for (let i = 0; i < 5; i++) {
    const code = randomCode();
    try {
      const r = await db.query<{ referral_code: string }>(
        'update profiles set referral_code = $2 where id = $1 and referral_code is null returning referral_code',
        [userId, code],
      );
      if (r[0]) return r[0].referral_code;
      const again = (await db.query<{ referral_code: string | null }>('select referral_code from profiles where id = $1', [userId]))[0];
      if (again?.referral_code) return again.referral_code;
    } catch {
      // коллизия уникального индекса — пробуем другой код
    }
  }
  throw new Error('referral_code_failed');
}

/**
 * Привязывает человека к пригласившему. Только если: код существует, это не он сам, он ещё ни к кому не привязан
 * и ещё ничего не покупал. Возвращает true, если привязка сделана.
 */
export async function attachReferral(userId: string, rawCode: unknown): Promise<boolean> {
  const code = normalizeRefCode(rawCode);
  if (!code) return false;
  const db = await getDb();
  const r = await db.query(
    `update profiles set referred_by = (select id from profiles where referral_code = $2)
      where id = $1 and referred_by is null
        and (select id from profiles where referral_code = $2) is not null
        and (select id from profiles where referral_code = $2) <> $1
        and not exists (select 1 from payments where user_id = $1)
      returning id`,
    [userId, code],
  );
  return r.length > 0;
}

export interface ReferralReward {
  referrerId: string;
  referrerTelegramId: number;
  referrerLang: string;
  days: number;
  until: string | null;
}

/**
 * Начисляет награду пригласившему за первую покупку приглашённого. Вызывается один раз при выдаче доступа;
 * повторный вызов для того же приглашённого вернёт null (unique по referee_id).
 * Если у пригласившего доступ «навсегда», дни не прибавляются (запись об этом остаётся с days = 0).
 */
export async function grantReferralReward(refereeId: string, orderId: string | null): Promise<ReferralReward | null> {
  const db = await getDb();
  return db.tx(async (q) => {
    const me = (await q.query<{ referred_by: string | null }>('select referred_by from profiles where id = $1', [refereeId]))[0];
    if (!me?.referred_by) return null;
    const referrer = (
      await q.query<{ id: string; telegram_id: number; trans_lang: string; access_until: string | null; blocked_at: string | null }>(
        'select id, telegram_id, trans_lang, access_until, blocked_at from profiles where id = $1 for update',
        [me.referred_by],
      )
    )[0];
    if (!referrer) return null;
    const lifetime = !!referrer.access_until && new Date(referrer.access_until).getTime() > Date.now() + 50 * 365 * 86_400_000;
    const days = lifetime ? 0 : REFERRAL_REWARD_DAYS;
    const ins = await q.query(
      'insert into referral_rewards (referrer_id, referee_id, order_id, days) values ($1, $2, $3, $4) on conflict (referee_id) do nothing returning id',
      [referrer.id, refereeId, orderId, days],
    );
    if (!ins.length) return null;
    let until: string | null = referrer.access_until ? new Date(referrer.access_until).toISOString() : null;
    if (days > 0) {
      const u = (
        await q.query<{ access_until: Date | string }>(
          `update profiles set access_until = greatest(coalesce(access_until, now()), now()) + make_interval(days => $2::int) where id = $1 returning access_until`,
          [referrer.id, days],
        )
      )[0];
      until = new Date(u.access_until).toISOString();
    }
    return { referrerId: referrer.id, referrerTelegramId: Number(referrer.telegram_id), referrerLang: referrer.trans_lang, days, until };
  });
}

export interface ReferralStats {
  invited: number;
  bought: number;
  daysEarned: number;
}

export async function referralStats(userId: string): Promise<ReferralStats> {
  const db = await getDb();
  const r = (
    await db.query<{ invited: number; bought: number; days: number }>(
      `select (select count(*) from profiles where referred_by = $1)::int as invited,
              (select count(*) from referral_rewards where referrer_id = $1)::int as bought,
              (select coalesce(sum(days), 0) from referral_rewards where referrer_id = $1)::int as days`,
      [userId],
    )
  )[0];
  return { invited: r?.invited ?? 0, bought: r?.bought ?? 0, daysEarned: r?.days ?? 0 };
}
