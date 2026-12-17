import Link from 'next/link';
import { accessInfo, requireUser } from '@/lib/auth';
import { getStats } from '@/lib/repo/users';
import { getPlanPrices } from '@/lib/repo/config';
import { getDisplayCurrency } from '@/lib/site-currency';
import { getDb } from '@/lib/db';
import { ClaimForm, SettingsForm } from '@/components/ProfileForms';
import ThemeSwitcher from '@/components/ThemeSwitcher';
import { formatDate, formatPrice } from '@/lib/utils';
import { makeT, uiLangOf } from '@/lib/ui-i18n';
import { env } from '@/lib/env';
import { ensureReferralCode, referralStats, REFERRAL_REWARD_DAYS } from '@/lib/repo/referrals';
import ReferralCard from '@/components/ReferralCard';
import { isLifetimeAccess } from '@/lib/plans';
import { GUARANTEE_EXTENSION_DAYS } from '@/lib/engine';

export const metadata = { title: 'Профиль' };

export default async function ProfilePage() {
  const user = await requireUser();
  const t = makeT(uiLangOf(user.trans_lang));
  const [stats, acc, pricing] = await Promise.all([getStats(user.id), accessInfo(user), getPlanPrices()]);
  const refCode = await ensureReferralCode(user.id);
  const refStats = await referralStats(user.id);
  const db = await getDb();
  const claims = await db.query(`select to_char(exam_date, 'YYYY-MM-DD') as exam_date, result, days_added, revoked from exam_claims where user_id = $1 order by created_at desc limit 10`, [user.id]);

  return (
    <div className="space-y-6">
      <div className="card flex items-center gap-4 p-4">
        {user.photo_url ? (
          // eslint-disable-next-line @next/next/no-img-element
          <img src={user.photo_url} alt="" className="h-14 w-14 rounded-full" />
        ) : (
          <div className="flex h-14 w-14 items-center justify-center rounded-full bg-brand-600 text-xl font-bold">{(user.display_name ?? '?')[0]}</div>
        )}
        <div>
          <div className="text-lg font-semibold">{user.display_name}</div>
          <div className="text-sm text-slate-400">{user.telegram_username ? `@${user.telegram_username}` : `Telegram ID ${user.telegram_id}`}</div>
        </div>
      </div>

      <div className="grid grid-cols-2 gap-3">
        <div className="card p-4"><div className="text-2xl font-bold text-brand-400">{stats.total_answers}</div><div className="text-xs text-slate-400">{t('Всего ответов')}</div></div>
        <div className="card p-4"><div className="text-2xl font-bold text-green-600">{stats.accuracy}%</div><div className="text-xs text-slate-400">{t('Точность')}</div></div>
      </div>

      <section>
        <h2 className="mb-2 text-sm font-semibold text-slate-400">{t('Язык')}</h2>
        <SettingsForm study={user.study_lang} trans={user.trans_lang} auto={user.auto_translate} noTrans={user.no_translation} notify={user.notify} />
      </section>

      <section>
        <h2 className="mb-2 text-sm font-semibold text-slate-400">{t('Тема оформления')}</h2>
        <ThemeSwitcher />
      </section>

      <section>
        <h2 className="mb-2 text-sm font-semibold text-slate-400">{t('Подписка')}</h2>
        <div className="card space-y-3 p-4 text-sm">
          {acc.isAdmin && <p className="text-slate-700">{t('Администратор: все тесты открыты без ограничений.')}</p>}
          {acc.subscribed ? (
            isLifetimeAccess(user.access_until)
              ? <p>{t('Доступ открыт')} <b>{t('навсегда')}</b></p>
              : <p>{t('Доступ до')} <b>{formatDate(user.access_until)}</b> · {t('осталось')} {acc.daysLeft} {t.plural(acc.daysLeft, 'день|дня|дней')}</p>
          ) : acc.isAdmin ? null : (
            <p className="text-slate-700">
              {user.access_until ? t('Доступ закончился {date}.', { date: formatDate(user.access_until) }) : t('Подписки нет.')}
            </p>
          )}
          <Link href="/pay" className="btn btn-primary btn-sm">{acc.subscribed ? t('Продлить доступ') : t('Открыть доступ — от {price}', { price: formatPrice(pricing.week, getDisplayCurrency(user.trans_lang)) })}</Link>
        </div>
      </section>

      <section>
        <h2 className="mb-2 text-sm font-semibold text-slate-400">{t('Пригласить друга')}</h2>
        <ReferralCard link={`${env.siteUrl}/r/${refCode}`} days={REFERRAL_REWARD_DAYS} invited={refStats.invited} bought={refStats.bought} daysEarned={refStats.daysEarned} />
      </section>

      {user.guarantee_eligible && !user.exam_passed_at && (
        <section>
          <h2 className="mb-2 text-sm font-semibold text-slate-400">{t('Гарантия «до сдачи»')}</h2>
          <div className="card space-y-3 p-4 text-sm">
            <p className="text-slate-700">
              {t('Если экзамен не сдан с первого раза — отметьте это, и доступ продлится на {n} дней. Так можно повторять, пока не сдадите.', { n: GUARANTEE_EXTENSION_DAYS })}
            </p>
            <ClaimForm />
            {claims.length > 0 && (
              <ul className="space-y-1 border-t border-slate-200 pt-3 text-xs text-slate-400">
                {claims.map((c: any, i: number) => (
                  <li key={i} className={c.revoked ? 'line-through opacity-50' : ''}>
                    {formatDate(c.exam_date + 'T12:00:00Z')} · {c.result === 'passed' ? t('сдал(а)') : t('не сдал(а), +{n} дн.', { n: c.days_added })}
                  </li>
                ))}
              </ul>
            )}
          </div>
        </section>
      )}
      {user.exam_passed_at && (
        <div className="card p-4 text-center text-green-600">{t('Экзамен сдан {date} — поздравляем! 🎉', { date: formatDate(user.exam_passed_at) })}</div>
      )}

      <div className="space-y-2 pt-2">
        {user.is_admin && <Link href="/admin" className="btn btn-ghost w-full">{t('Админка')}</Link>}
        <form action="/api/auth/logout" method="post">
          <button className="btn btn-ghost w-full text-slate-400">{t('Выйти')}</button>
        </form>
        <p className="pt-2 text-center text-xs text-slate-600">
          <Link href="/legal" className="underline">{t('Условия и конфиденциальность')}</Link>
        </p>
      </div>
    </div>
  );
}
