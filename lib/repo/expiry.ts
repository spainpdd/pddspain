import { getDb } from '../db';

/** За сколько дней до конца доступа напоминаем */
export const EXPIRY_WARN_DAYS = 3;
/** Через сколько дней после конца доступа пишем «доступ закончился» и сколько дней после этого ещё готовы написать (на случай пропущенного запуска) */
export const EXPIRED_AFTER_DAYS = 1;
export const EXPIRED_WINDOW_DAYS = 4;

export interface ExpiryCandidate {
  user_id: string;
  telegram_id: number;
  display_name: string | null;
  trans_lang: string;
  access_until: string;
  kind: 'soon' | 'ended';
}

const BASE = `from profiles p
  where p.notify and p.blocked_at is null and not p.is_admin and p.exam_passed_at is null and p.access_until is not null`;

/** Кому пора написать: доступ скоро закончится или уже закончился (для текущей даты окончания сообщение ещё не отправляли) */
export async function listExpiryCandidates(): Promise<ExpiryCandidate[]> {
  const db = await getDb();
  const soon = await db.query<any>(
    `select p.id as user_id, p.telegram_id, p.display_name, p.trans_lang, p.access_until ${BASE}
       and p.access_until > now() and p.access_until <= now() + make_interval(days => $1::int)
       and p.expiry_warned_for is distinct from p.access_until`,
    [EXPIRY_WARN_DAYS],
  );
  const ended = await db.query<any>(
    `select p.id as user_id, p.telegram_id, p.display_name, p.trans_lang, p.access_until ${BASE}
       and p.access_until <= now() - make_interval(days => $1::int)
       and p.access_until >  now() - make_interval(days => $2::int)
       and p.expired_notice_for is distinct from p.access_until`,
    [EXPIRED_AFTER_DAYS, EXPIRED_WINDOW_DAYS],
  );
  const iso = (v: unknown) => (v instanceof Date ? v.toISOString() : String(v));
  return [
    ...soon.map((r: any) => ({ ...r, telegram_id: Number(r.telegram_id), access_until: iso(r.access_until), kind: 'soon' as const })),
    ...ended.map((r: any) => ({ ...r, telegram_id: Number(r.telegram_id), access_until: iso(r.access_until), kind: 'ended' as const })),
  ];
}

/** Атомарно «занимает» право отправить сообщение для этой даты окончания: параллельные запуски не продублируют. true — занято нами */
export async function claimExpiryNotice(c: ExpiryCandidate): Promise<boolean> {
  const db = await getDb();
  const col = c.kind === 'soon' ? 'expiry_warned_for' : 'expired_notice_for';
  const r = await db.query(
    `update profiles set ${col} = access_until where id = $1 and access_until = $2::timestamptz and ${col} is distinct from access_until returning id`,
    [c.user_id, c.access_until],
  );
  return r.length > 0;
}
