import 'server-only';
import { getDb } from '../db';

export const FUNNEL_PERIODS = [7, 30, 90, 0] as const; // 0 = за всё время

export interface FunnelStep {
  key: string;
  label: string;
  hint: string;
  count: number;
}

export interface Funnel {
  days: number;
  steps: FunnelStep[];
  /** начали оплату, но не оплатили (последние) */
  abandoned: { id: string; display_name: string | null; telegram_username: string | null; trans_lang: string | null; created_at: string }[];
}

/** Когда человек впервые открыл «Оплату»: пишем один раз, чтобы считать воронку. Ошибки не мешают открыть страницу. */
export async function markPayViewed(userId: string) {
  try {
    const db = await getDb();
    await db.query(`update profiles set pay_viewed_at = now() where id = $1 and pay_viewed_at is null`, [userId]);
  } catch (e) {
    console.error('markPayViewed failed', e);
  }
}

/**
 * Воронка по когорте: берём тех, кто зарегистрировался за период (админы не считаются), и смотрим, как далеко они дошли.
 * Каждый следующий шаг включает тех, кто дошёл дальше него (например, оплатил без записи «открыл /pay» — всё равно считается).
 */
export async function getFunnel(days: number): Promise<Funnel> {
  const db = await getDb();
  const since = days > 0 ? `p.created_at >= now() - ($1::int * interval '1 day')` : `$1::int = 0`;
  const rows = await db.query(
    `with u as (
       select p.id,
         exists (select 1 from answer_log a where a.user_id = p.id) as answered,
         (select count(*) from test_progress tp where tp.user_id = p.id and tp.attempts > 0) >= 3 as tests3,
         p.pay_viewed_at is not null as viewed,
         exists (select 1 from prodamus_orders o where o.user_id = p.id and not o.is_test) as started,
         exists (select 1 from prodamus_orders o where o.user_id = p.id and not o.is_test and o.status = 'paid' and o.refunded_at is null) as paid
       from profiles p
       where not p.is_admin and ${since}
     ), c as (
       select id,
         paid as s6,
         (started or paid) as s5,
         (viewed or started or paid) as s4,
         (tests3 or viewed or started or paid) as s3,
         (answered or tests3 or viewed or started or paid) as s2
       from u
     )
     select count(*)::int as s1, count(*) filter (where s2)::int as s2, count(*) filter (where s3)::int as s3,
            count(*) filter (where s4)::int as s4, count(*) filter (where s5)::int as s5, count(*) filter (where s6)::int as s6
     from c`,
    [days],
  );
  const r = rows[0] ?? {};
  const steps: FunnelStep[] = [
    { key: 'registered', label: 'Зарегистрировались', hint: 'вошли через Telegram', count: r.s1 ?? 0 },
    { key: 'answered', label: 'Начали решать', hint: 'ответили хотя бы на один вопрос', count: r.s2 ?? 0 },
    { key: 'tests3', label: 'Прошли 3 теста и больше', hint: 'дошли до конца бесплатного первого дня', count: r.s3 ?? 0 },
    { key: 'viewed', label: 'Открыли страницу оплаты', hint: 'считается с момента выхода этой версии', count: r.s4 ?? 0 },
    { key: 'started', label: 'Нажали «Оплатить»', hint: 'создан счёт в Prodamus (без тестовых)', count: r.s5 ?? 0 },
    { key: 'paid', label: 'Оплатили', hint: 'без возвратов', count: r.s6 ?? 0 },
  ];
  const ab = await db.query(
    `select p.id, p.display_name, p.telegram_username, p.trans_lang, o.created_at
       from profiles p
       join lateral (select created_at from prodamus_orders o where o.user_id = p.id and not o.is_test order by created_at desc limit 1) o on true
      where not p.is_admin and ${since}
        and not exists (select 1 from prodamus_orders x where x.user_id = p.id and not x.is_test and x.status = 'paid' and x.refunded_at is null)
      order by o.created_at desc limit 10`,
    [days],
  );
  return { days, steps, abandoned: ab.map((x: any) => ({ id: x.id, display_name: x.display_name, telegram_username: x.telegram_username, trans_lang: x.trans_lang, created_at: new Date(x.created_at).toISOString() })) };
}
