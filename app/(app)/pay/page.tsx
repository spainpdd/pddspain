import { Check } from 'lucide-react';
import { accessInfo, requireUser } from '@/lib/auth';
import { prodamusConfigured } from '@/lib/prodamus-pay';
import { env } from '@/lib/env';
import { chargeNote } from '@/lib/currency';
import { getDisplayCurrency } from '@/lib/site-currency';
import { getPlanPrices } from '@/lib/repo/config';
import { DEFAULT_PLAN, PAY_FEATURES, PLANS, isLifetimeAccess, perDayAmount } from '@/lib/plans';
import PayForm, { type PlanView } from '@/components/PayForm';
import { formatDate, formatPrice } from '@/lib/utils';
import { makeT, uiLangOf } from '@/lib/ui-i18n';
import { markPayViewed } from '@/lib/repo/funnel';

export const metadata = { title: 'Доступ' };

export default async function PayPage({ searchParams }: { searchParams: { from?: string } }) {
  const user = await requireUser();
  const [acc, prices] = await Promise.all([accessInfo(user), getPlanPrices()]);
  await markPayViewed(user.id, searchParams.from === 'paywall');
  const t = makeT(uiLangOf(user.trans_lang));
  const cur = getDisplayCurrency(user.trans_lang);
  const plans: PlanView[] = PLANS.map((p) => ({
    id: p.id,
    title: t(p.title),
    days: p.days,
    price: formatPrice(prices[p.id], cur),
    perDay: perDayAmount(prices[p.id], p.days, cur),
    guarantee: p.guarantee,
    lifetime: p.lifetime,
    note: chargeNote(prices[p.id], cur, t),
  }));
  return (
    <div>
      <h1 className="text-2xl font-bold">{t('Полный доступ')}</h1>
      <p className="mt-1 text-sm text-slate-400">{t('Выберите срок. Один платёж, без автопродления.')}</p>

      <div className="card mt-6 p-5">
        <PayForm plans={plans} defaultPlan={DEFAULT_PLAN} configured={prodamusConfigured()} testMode={env.prodamusTest} />
        <ul className="mt-6 space-y-2.5 border-t border-slate-200/60 pt-5 text-left text-sm text-slate-700">
          {PAY_FEATURES.map((item) => (
            <li key={item} className="flex gap-2.5"><Check size={18} className="mt-0.5 shrink-0 text-green-600" />{t(item)}</li>
          ))}
        </ul>
        {acc.subscribed && (isLifetimeAccess(user.access_until)
          ? <p className="mt-5 text-xs text-slate-500">{t('У вас уже открыт безлимитный доступ — докупать ничего не нужно.')}</p>
          : <p className="mt-5 text-xs text-slate-500">{t('Сейчас доступ до {date}; купленные дни добавятся к этому сроку.', { date: formatDate(user.access_until) })}</p>)}
      </div>
    </div>
  );
}
