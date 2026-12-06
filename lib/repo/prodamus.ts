import { getDb } from '../db';

export interface Order {
  order_id: string;
  user_id: string;
  sum_kopecks: number;
  status: 'pending' | 'paid';
  is_test: boolean;
  shown_currency: string | null;
  shown_amount: string | null;
  plan: string;
  days: number;
  consent_at: string | null;
  created_at: string;
  paid_at: string | null;
}

const COLS = `order_id::text as order_id, user_id, round(sum_rub * 100)::int as sum_kopecks, status, is_test,
  shown_currency, shown_amount::text as shown_amount, plan, days, consent_at, created_at, paid_at`;

/** Создаёт заказ и возвращает его номер (order_id) */
export async function createOrder(p: {
  userId: string;
  kopecks: number;
  plan?: string;
  days?: number;
  isTest: boolean;
  shownCurrency?: string;
  shownAmount?: number;
  consentAt?: Date | null;
}): Promise<string> {
  const db = await getDb();
  const rows = await db.query<{ order_id: string }>(
    `insert into prodamus_orders (user_id, sum_rub, is_test, shown_currency, shown_amount, consent_at, plan, days)
     values ($1, $2::numeric / 100, $3, $4, $5, $6, $7, $8) returning order_id::text as order_id`,
    [p.userId, p.kopecks, p.isTest, p.shownCurrency ?? null, p.shownAmount ?? null, p.consentAt ?? null, p.plan ?? 'd100', p.days ?? 100],
  );
  return rows[0].order_id;
}

export async function getOrder(orderId: string): Promise<Order | null> {
  if (!/^\d{1,18}$/.test(orderId)) return null;
  const db = await getDb();
  const rows = await db.query<Order>(`select ${COLS} from prodamus_orders where order_id = $1::bigint`, [orderId]);
  return rows[0] ?? null;
}

/** pending → paid ровно один раз. true — этот вызов и перевёл заказ в paid */
export async function markOrderPaid(orderId: string, p: { method?: string | null; prodamusId?: string | null } = {}): Promise<boolean> {
  if (!/^\d{1,18}$/.test(orderId)) return false;
  const db = await getDb();
  const rows = await db.query(
    `update prodamus_orders set status = 'paid', paid_at = now(), payment_method = $2, prodamus_id = $3
     where order_id = $1::bigint and status = 'pending' returning order_id`,
    [orderId, p.method ?? null, p.prodamusId ?? null],
  );
  return rows.length === 1;
}

/** Сколько неоплаченных заказов пользователь создал за последний час (защита от спама) */
export async function countRecentPendingOrders(userId: string): Promise<number> {
  const db = await getDb();
  const rows = await db.query<{ n: number }>(
    `select count(*)::int as n from prodamus_orders
     where user_id = $1 and status = 'pending' and created_at > now() - interval '1 hour'`,
    [userId],
  );
  return rows[0]?.n ?? 0;
}

/* ───────── напоминания о неоплаченных заказах ───────── */

/** Напоминаем не раньше чем через столько часов после создания заказа (человек мог ещё платить) … */
export const REMINDER_MIN_AGE_HOURS = 2;
/** … и не позже чем через столько (старое напоминание уже не к месту) */
export const REMINDER_MAX_AGE_HOURS = 48;
/** Одному человеку — не чаще одного напоминания за столько дней, как бы много заказов он ни создавал */
export const REMINDER_USER_GAP_DAYS = 7;

export interface ReminderCandidate {
  order_id: string;
  user_id: string;
  telegram_id: number;
  display_name: string | null;
  trans_lang: string;
  plan: string;
}

/**
 * Кому напомнить: по одному (самому свежему) неоплаченному боевому заказу на человека. Условия:
 * заказ не тестовый, возраст от REMINDER_MIN_AGE_HOURS до REMINDER_MAX_AGE_HOURS, по нему ещё не напоминали;
 * человек не заблокирован, не отписан от бота (/stop), не администратор, платного доступа сейчас нет
 * и за последние REMINDER_USER_GAP_DAYS дней ему уже не напоминали.
 */
export async function listReminderCandidates(): Promise<ReminderCandidate[]> {
  const db = await getDb();
  return db.query<ReminderCandidate>(
    `select distinct on (o.user_id) o.order_id::text as order_id, o.user_id, p.telegram_id, p.display_name, p.trans_lang, o.plan
       from prodamus_orders o join profiles p on p.id = o.user_id
      where o.status = 'pending' and not o.is_test and o.reminder_sent_at is null
        and o.created_at <= now() - make_interval(hours => $1::int)
        and o.created_at >  now() - make_interval(hours => $2::int)
        and p.notify and p.blocked_at is null and not p.is_admin
        and (p.access_until is null or p.access_until <= now())
        and not exists (select 1 from prodamus_orders r where r.user_id = o.user_id and r.status = 'paid' and r.paid_at > o.created_at)
        and not exists (select 1 from prodamus_orders r where r.user_id = o.user_id and r.reminder_sent_at > now() - make_interval(days => $3::int))
      order by o.user_id, o.created_at desc`,
    [REMINDER_MIN_AGE_HOURS, REMINDER_MAX_AGE_HOURS, REMINDER_USER_GAP_DAYS],
  );
}

/** Захватывает право отправить напоминание по заказу (атомарно: параллельные запуски не продублируют). true — захвачено */
export async function claimReminder(orderId: string): Promise<boolean> {
  if (!/^\d{1,18}$/.test(orderId)) return false;
  const db = await getDb();
  const rows = await db.query(
    `update prodamus_orders set reminder_sent_at = now(), reminder_result = 'sending'
      where order_id = $1::bigint and status = 'pending' and reminder_sent_at is null returning order_id`,
    [orderId],
  );
  return rows.length === 1;
}

export async function setReminderResult(orderId: string, result: 'sent' | 'blocked' | 'failed') {
  if (!/^\d{1,18}$/.test(orderId)) return;
  const db = await getDb();
  await db.query(`update prodamus_orders set reminder_result = $2 where order_id = $1::bigint`, [orderId, result]);
}

/** Человек нажал «Нужна помощь»: помечаем заказ (только свой). Возвращает заказ или null */
export async function markHelpRequested(orderId: string, userId: string): Promise<Order | null> {
  const o = await getOrder(orderId);
  if (!o || o.user_id !== userId) return null;
  const db = await getDb();
  await db.query(`update prodamus_orders set help_requested_at = coalesce(help_requested_at, now()) where order_id = $1::bigint`, [orderId]);
  return o;
}
