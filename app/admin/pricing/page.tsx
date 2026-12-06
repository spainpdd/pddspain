import { getPlanPrices } from '@/lib/repo/config';
import { PricingForm } from '@/components/admin/PricingForm';

export default async function PricingPage() {
  const prices = await getPlanPrices();
  return (
    <div>
      <h1 className="mb-1 text-2xl font-bold">Цены</h1>
      <p className="mb-5 max-w-xl text-sm text-slate-400">
        Четыре тарифа: 7 дней, 2 месяца (60 дней), 100 дней и «Безлимит навсегда» (на лендинге он не показывается, только на странице оплаты внутри приложения). Реально списывается только цена в рублях (через Prodamus). Пользователям в Европе показывается цена в евро, в Армении — в драмах,
        в России — в рублях; в евро и драмах это пересчёт, итоговая сумма в валюте карты зависит от курса банка. Курс меняется — обновляйте вручную.
        Цена за день под каждым тарифом считается сама.
      </p>
      <PricingForm prices={prices} />
    </div>
  );
}
