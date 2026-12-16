/**
 * Тарифы доступа. Это не автоподписка: пользователь платит один раз за выбранный срок,
 * а когда доступ заканчивается — оплачивает снова (Prodamus видит обычные разовые платежи).
 * Гарантия «не сдали с первого раза — +30 дней» действует только на тарифе с guarantee = true.
 */
import type { Pricing } from './repo/config';
import type { ShowCurrency } from './currency';

export type PlanId = 'week' | 'm2' | 'd100' | 'life';

/** «Навсегда» = 100 лет доступа: отдельного поля в базе не нужно, всё работает через access_until */
export const LIFETIME_DAYS = 36500;

export interface Plan {
  id: PlanId;
  days: number;
  /** Название в интерфейсе */
  title: string;
  guarantee: boolean;
  /** Бессрочный тариф: не показывается на лендинге, на /pay стоит отдельной строкой без «цены в день» */
  lifetime?: boolean;
}

export const PAY_FEATURES = [
  'Все тесты и раздел ошибок по 5 вопросов',
  'ES / EN с переводом на русский, армянский и китайский в один тап',
  'Пояснение по правилам после каждого ответа',
  'Гарантия на тарифе «100 дней»: не сдали с первого раза — доступ продлевается на 30 дней',
] as const;

export const PLANS: readonly Plan[] = [
  { id: 'week', days: 7, title: '7 дней', guarantee: false },
  { id: 'm2', days: 60, title: '2 месяца', guarantee: false },
  { id: 'd100', days: 100, title: '100 дней', guarantee: true },
  { id: 'life', days: LIFETIME_DAYS, title: 'Безлимит навсегда', guarantee: false, lifetime: true },
];

/** Тарифы для публичной витрины (лендинг): без бессрочного */
export const PUBLIC_PLANS: readonly Plan[] = PLANS.filter((p) => !p.lifetime);

export const DEFAULT_PLAN: PlanId = 'd100';

export function isPlanId(x: unknown): x is PlanId {
  return x === 'week' || x === 'm2' || x === 'd100' || x === 'life';
}

export function getPlan(id: unknown): Plan | null {
  return PLANS.find((p) => p.id === id) ?? null;
}

/** Цены по умолчанию для коротких тарифов (100 дней живёт в основной записи цен). Курс как у основного тарифа: 1 € = 100 ₽ */
export const DEFAULT_SHORT_PRICES: Record<'week' | 'm2' | 'life', Pricing> = {
  week: { eur_cents: 1000, rub: 1000, amd: 4900 },
  m2: { eur_cents: 3500, rub: 3500, amd: 17100 },
  life: { eur_cents: 50000, rub: 50000, amd: 244000 },
};

/** Доступ, который заканчивается через 50+ лет, считаем «навсегда» (для подписей в интерфейсе) */
export function isLifetimeAccess(until: string | Date | null | undefined, now = Date.now()): boolean {
  if (!until) return false;
  return new Date(until).getTime() - now > 50 * 365 * 86_400_000;
}

/** Сколько стоит день доступа: «0,49 €», «143 ₽», «700 ֏» */
export function perDayAmount(p: Pricing, days: number, cur: ShowCurrency): string {
  if (cur === 'RUB') return `${Math.round(p.rub / days).toLocaleString('ru-RU')} ₽`;
  if (cur === 'AMD') return `${Math.round(p.amd / days).toLocaleString('ru-RU')} ֏`;
  return `${(p.eur_cents / 100 / days).toFixed(2).replace('.', ',')} €`;
}
