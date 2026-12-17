import 'server-only';
import { getDb } from '../db';

export const FUNNEL_PERIODS = [7, 30, 90, 0] as const; // 0 = за всё время

export interface FunnelStep {
  key: string;
  label: string;
  hint: string;
  count: number;
  /** дополнительная строка под шагом (ответвление, не этап) */
  note?: string;
}

/** Строка разбивки: одна группа людей и сколько из них дошло до каждого шага (в том же порядке, что FunnelStep) */
export interface FunnelSegment {
  key: string;
  label: string;
  counts: number[];
}

export interface Funnel {
  days: number;
  steps: FunnelStep[];
  byLang: FunnelSegment[];
  bySource: FunnelSegment[];
  /** начали оплату, но не оплатили (последние) */
  abandoned: { id: string; display_name: string | null; telegram_username: string | null; trans_lang: string | null; created_at: string }[];
}

const STEPS: { key: string; label: string; hint: string }[] = [
  { key: 'registered', label: 'Зарегистрировались', hint: 'вошли через Telegram' },
  { key: 'answered', label: 'Начали решать', hint: 'ответили хотя бы на один вопрос' },
  { key: 'tests3', label: 'Прошли 3 теста и больше', hint: 'дошли до конца бесплатного первого дня' },
  { key: 'viewed', label: 'Открыли страницу оплаты', hint: 'считается с момента выхода этой версии' },
  { key: 'started', label: 'Нажали «Оплатить»', hint: 'создан счёт в Prodamus (без тестовых)' },
  { key: 'paid', label: 'Оплатили', hint: 'без возвратов' },
];

export const LANG_LABEL: Record<string, string> = { ru: 'Русский', hy: 'Հայերեն', zh: '中文' };
export const SOURCE_LABEL: Record<string, string> = { referral: 'По приглашению друга', direct: 'Сам(а): лендинг и прямые ссылки' };

/**
 * Когда человек впервые открыл «Оплату» (и, если пришёл с закрытого платного теста, когда впервые упёрся в платный тест).
 * Пишем один раз, чтобы считать воронку. Ошибки не мешают открыть страницу.
 */
export async function markPayViewed(userId: string, fromPaywall = false) {
  try {
    const db = await getDb();
    await db.query(
      `update profiles set
         pay_viewed_at   = coalesce(pay_viewed_at, now()),
         paywall_hit_at  = case when $2::boolean then coalesce(paywall_hit_at, now()) else paywall_hit_at end
       where id = $1`,
      [userId, fromPaywall],
    );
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
  const cte = `with u as (
       select p.id, p.trans_lang, (p.referred_by is not null) as referred,
         exists (select 1 from answer_log a where a.user_id = p.id) as answered,
         (select count(*) from test_progress tp where tp.user_id = p.id and tp.attempts > 0) >= 3 as tests3,
         p.paywall_hit_at is not null as paywall,
         p.pay_viewed_at is not null as viewed,
         exists (select 1 from prodamus_orders o where o.user_id = p.id and not o.is_test) as started,
         exists (select 1 from prodamus_orders o where o.user_id = p.id and not o.is_test and o.status = 'paid' and o.refunded_at is null) as paid
       from profiles p
       where not p.is_admin and ${since}
     ), c as (
       select id, trans_lang, referred,
         paid as s6,
         (started or paid) as s5,
         (viewed or paywall or started or paid) as s4,
         (tests3 or viewed or paywall or started or paid) as s3,
         (answered or tests3 or viewed or paywall or started or paid) as s2,
         paywall
       from u
     )`;
  const agg = `count(*)::int as s1, count(*) filter (where s2)::int as s2, count(*) filter (where s3)::int as s3,
            count(*) filter (where s4)::int as s4, count(*) filter (where s5)::int as s5, count(*) filter (where s6)::int as s6,
            count(*) filter (where paywall)::int as pw`;
  const toCounts = (r: any) => [1, 2, 3, 4, 5, 6].map((i) => Number(r?.[`s${i}`] ?? 0));

  const total = (await db.query(`${cte} select ${agg} from c`, [days]))[0];
  const counts = toCounts(total);
  const paywallHits = Number(total?.pw ?? 0);
  const steps: FunnelStep[] = STEPS.map((s, i) => ({ ...s, count: counts[i], note: s.key === 'viewed' ? `из них упёрлись в платный тест: ${paywallHits}` : undefined }));

  const langRows = await db.query(`${cte} select trans_lang as g, ${agg} from c group by trans_lang order by count(*) desc`, [days]);
  const byLang: FunnelSegment[] = langRows.map((r: any) => ({ key: r.g, label: LANG_LABEL[r.g] ?? String(r.g).toUpperCase(), counts: toCounts(r) }));

  const srcRows = await db.query(`${cte} select case when referred then 'referral' else 'direct' end as g, ${agg} from c group by 1 order by 1 desc`, [days]);
  const bySource: FunnelSegment[] = srcRows.map((r: any) => ({ key: r.g, label: SOURCE_LABEL[r.g] ?? r.g, counts: toCounts(r) }));

  const ab = await db.query(
    `select p.id, p.display_name, p.telegram_username, p.trans_lang, o.created_at
       from profiles p
       join lateral (select created_at from prodamus_orders o where o.user_id = p.id and not o.is_test order by created_at desc limit 1) o on true
      where not p.is_admin and ${since}
        and not exists (select 1 from prodamus_orders x where x.user_id = p.id and not x.is_test and x.status = 'paid' and x.refunded_at is null)
      order by o.created_at desc limit 10`,
    [days],
  );
  return {
    days,
    steps,
    byLang,
    bySource,
    abandoned: ab.map((x: any) => ({ id: x.id, display_name: x.display_name, telegram_username: x.telegram_username, trans_lang: x.trans_lang, created_at: new Date(x.created_at).toISOString() })),
  };
}
