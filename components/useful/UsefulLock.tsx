import Link from 'next/link';
import { Lock } from 'lucide-react';
import { makeT, type UiLang } from '@/lib/ui-i18n';

/** Заглушка раздела «Полезно» для тех, у кого нет оплаченного доступа */
export default function UsefulLock({ lang = 'ru' }: { lang?: UiLang }) {
  const t = makeT(lang);
  return (
    <div>
      <h1 className="text-2xl font-bold">{t('Полезно')}</h1>
      <div className="card mt-6 p-6 text-center" data-testid="useful-locked">
        <Lock className="mx-auto mb-3 text-slate-400" />
        <p className="font-semibold text-slate-800">{t('Раздел для учеников с доступом')}</p>
        <p className="mt-1.5 text-sm text-slate-500">{t('Здесь собраны инструкции: медсправка, запись на экзамен, обмен прав из других стран.')}</p>
        <Link href="/pay" className="btn btn-primary mt-5 w-full">{t('Открыть доступ')}</Link>
      </div>
    </div>
  );
}
