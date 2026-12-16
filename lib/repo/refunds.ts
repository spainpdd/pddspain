import { getDb } from '../db';
import { ValidationError } from './admin';
import { writeAudit } from './admin-users';
import type { Profile } from '../types';

const iso = (v: unknown) => (v instanceof Date ? v.toISOString() : ((v as string | null) ?? null));

/**
 * Отметка возврата по оплаченному заказу Prodamus. Сам возврат денег делается в кабинете Prodamus
 * («Заказы» → заказ → «Сделать возврат»); здесь мы только фиксируем его у себя и по желанию снимаем дни доступа.
 * Повторная отметка невозможна. Тестовые заказы тоже можно отметить (деньги там не списывались, но доступ мог быть выдан).
 */
export async function adminRefundOrder(admin: Profile, orderId: string, opts: { removeDays: boolean; reason?: string }) {
  if (!/^\d{1,18}$/.test(orderId)) throw new ValidationError('Неверный номер заказа');
  const db = await getDb();
  return db.tx(async (q) => {
    const o = (
      await q.query<{ order_id: string; user_id: string; status: string; days: number; plan: string; refunded_at: string | null }>(
        `select order_id::text as order_id, user_id, status, days, plan, refunded_at from prodamus_orders where order_id = $1::bigint for update`,
        [orderId],
      )
    )[0];
    if (!o) throw new ValidationError('Заказ не найден');
    if (o.status !== 'paid') throw new ValidationError('Возврат можно отметить только по оплаченному заказу');
    if (o.refunded_at) throw new ValidationError('По этому заказу возврат уже отмечен');
    const u = (await q.query<any>(`select id, telegram_id, telegram_username, display_name, access_until from profiles where id = $1 for update`, [o.user_id]))[0];
    if (!u) throw new ValidationError('Пользователь не найден');

    let after = iso(u.access_until);
    if (opts.removeDays && o.days > 0) {
      // доступ не уходит в прошлое из-за возврата: заканчивается «сейчас»; если он и так уже закончился — не трогаем
      const r = (
        await q.query<{ access_until: Date | string | null }>(
          `update profiles set access_until = least(access_until, greatest(now(), access_until - make_interval(days => $2::int))) where id = $1 and access_until is not null returning access_until`,
          [o.user_id, o.days],
        )
      )[0];
      after = iso(r?.access_until ?? null);
    }
    await q.query(`update prodamus_orders set refunded_at = now(), refund_days_removed = $2 where order_id = $1::bigint`, [orderId, opts.removeDays ? o.days : 0]);
    const name = u.display_name || (u.telegram_username ? `@${u.telegram_username}` : `id${u.telegram_id}`);
    await writeAudit(q, admin, 'refund_order', { id: o.user_id, name }, {
      order: orderId, plan: o.plan, days_removed: opts.removeDays ? o.days : 0, before: iso(u.access_until), after, reason: String(opts.reason ?? '').trim().slice(0, 300),
    });
    return { until: after, daysRemoved: opts.removeDays ? o.days : 0 };
  });
}
