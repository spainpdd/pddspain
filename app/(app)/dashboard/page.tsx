import Link from 'next/link';
import { ArrowRight, Lock } from 'lucide-react';
import { accessInfo, requireUser } from '@/lib/auth';
import { getStats } from '@/lib/repo/users';
import { getCourse } from '@/lib/repo/content';
import { getPlanPrices } from '@/lib/repo/config';
import { PLANS, isLifetimeAccess, perDayAmount } from '@/lib/plans';
import { getDisplayCurrency } from '@/lib/site-currency';
import { TEST_COUNT, FIRST_DAY_FREE_TESTS, FREE_TEST_POOL, currentTest, canOpenTest, canOpenCheckpoint, readinessPercent } from '@/lib/engine';
import InstallHint from '@/components/InstallHint';
import StatsModal from '@/components/StatsModal';
import { formatDate, formatPrice } from '@/lib/utils';
import { makeT, uiLangOf } from '@/lib/ui-i18n';

export const metadata = { title: 'Главная' };

export default async function DashboardPage() {
  const user = await requireUser();
  const t = makeT(uiLangOf(user.trans_lang));
  const [stats, course, acc, pricing] = await Promise.all([getStats(user.id), getCourse(user.id), accessInfo(user), getPlanPrices()]);
  const tests = course.tests;
  const passed = tests.filter((t) => t.status === 'passed').length;
  const total = tests.length || TEST_COUNT;
  const cur = currentTest(tests);
  const curAllowed = cur ? canOpenTest(cur, acc) : true;
  // ближайшая непройденная проверка: когда сданы все тесты до неё — предлагаем её вместо следующего теста
  const check = course.checkpoints.find((c) => c.status === 'available');
  const readiness = readinessPercent(passed, total);
  const priceCur = getDisplayCurrency(user.trans_lang);
  const priceText = t('от {price}', { price: formatPrice(pricing.week, priceCur) });
  const perDayText = t('≈ {amount} в день при выборе 100 дней', { amount: perDayAmount(pricing.d100, PLANS[2].days, priceCur) });

  return (
    <div>
      <div className="mb-4 flex items-center justify-between">
        <div>
          <h1 className="text-2xl font-bold">{t('Привет, {name}', { name: user.display_name?.split(' ')[0] ?? t('друг') })}</h1>
          <p className="text-sm text-slate-400">
            {stats.today_answers
              ? t('Сегодня: {n} {answers}, верно {ok}', { n: stats.today_answers, answers: t.plural(stats.today_answers, 'ответ|ответа|ответов'), ok: stats.today_correct })
              : t('Сегодня ещё не занимались')}
          </p>
        </div>
      </div>

      <div className="mb-6">
        <StatsModal stats={stats} readiness={readiness} passedTests={passed} totalTests={total} />
      </div>

      <div className="grid grid-cols-3 gap-3">
        <Stat value={stats.total_answers} label={t('Всего ответов')} tone="text-brand-400" testid="stat-answers" />
        <Stat value={`${stats.accuracy}%`} label={t('Точность')} tone="text-green-600" />
        <Stat value={`${passed}/${total}`} label={t('Тестов сдано')} tone="text-amber-600" />
      </div>

      <div className="mt-6">
        <div className="mb-2 flex justify-between text-xs text-slate-400">
          <span>{t('Прогресс')}</span>
          <span>{readiness}%</span>
        </div>
        <div className="h-2 overflow-hidden rounded-full bg-slate-100">
          <div className="h-full rounded-full bg-brand-500" style={{ width: `${(passed / total) * 100}%` }} />
        </div>
      </div>

      <div className="mt-6 space-y-3">
        {tests.length === 0 ? (
          <div className="card p-5 text-sm text-slate-400">{t('Тесты ещё не добавлены. Загляните позже.')}</div>
        ) : check && !cur ? (
          canOpenCheckpoint(check.milestone, acc.paid) ? (
            <Link href={`/test/check/${check.milestone}`} className="btn btn-primary w-full text-lg" data-testid="cta-check">
              {check.kind === 'final' ? t('Финальная проверка') : t('Пройти проверку')} <ArrowRight size={20} />
            </Link>
          ) : (
            <Link href="/pay" className="btn btn-primary w-full text-lg">
              <Lock size={18} /> {t('Открыть все тесты')}
            </Link>
          )
        ) : cur ? (
          curAllowed ? (
            <Link href={`/test/${cur.category}/${cur.number}`} className="btn btn-primary w-full text-lg" data-testid="cta-continue">
              {passed ? t('Продолжить: тест {n}', { n: cur.display }) : t('Начать: тест {n}', { n: cur.display })} <ArrowRight size={20} />
            </Link>
          ) : (
            <Link href="/pay" className="btn btn-primary w-full text-lg">
              <Lock size={18} /> {t('Открыть все тесты')}
            </Link>
          )
        ) : (
          <div className="card p-5 text-center text-green-600">{t('Все доступные тесты сданы')} 🎉</div>
        )}

        <Link href="/errors" className="card flex items-center justify-between p-4 hover:bg-ink-800" data-testid="link-errors">
          <div>
            <div className="font-medium">{t('Раздел ошибок')}</div>
            <div className="text-xs text-slate-400">{t('По 5 вопросов, в которых вы ошибались')}</div>
          </div>
          <span className={stats.errors_pending ? 'rounded-full bg-red-500/15 px-3 py-1 text-sm font-semibold text-red-700' : 'text-sm text-slate-500'} data-testid="errors-pending">
            {stats.errors_pending}
          </span>
        </Link>
      </div>

      <div className="card mt-6 p-4 text-sm">
        {acc.isAdmin && !acc.subscribed ? (
          <p className="text-slate-700">{t('Администратор: все тесты открыты без ограничений.')}</p>
        ) : acc.paid ? (
          <p className="text-slate-700">
            {isLifetimeAccess(user.access_until) ? (
              <>{t('Доступ открыт')} <b>{t('навсегда')}</b></>
            ) : (
              <>
                {t('Доступ открыт до')} <b>{formatDate(user.access_until)}</b>{' '}
                <span className="text-slate-500">
                  ({t('осталось {n} {days}', { n: acc.daysLeft, days: t.plural(acc.daysLeft, 'день|дня|дней') })})
                </span>
              </>
            )}
          </p>
        ) : (
          <div className="flex items-center justify-between gap-3">
            <p className="text-slate-400">
              {acc.freeFirstDay
                ? t('Бесплатно: {n} теста в первый день, дальше по одному в день (из первых {pool}).', { n: FIRST_DAY_FREE_TESTS, pool: FREE_TEST_POOL })
                : t('Бесплатно: 1 тест в день (из первых {pool}).', { pool: FREE_TEST_POOL })}{' '}
              {t('Полный доступ')} — {priceText} ({perDayText}).
            </p>
            <Link href="/pay" className="btn btn-primary btn-sm shrink-0">
              {t('Открыть')}
            </Link>
          </div>
        )}
      </div>

      <InstallHint />
    </div>
  );
}

function Stat({ value, label, tone, testid }: { value: string | number; label: string; tone: string; testid?: string }) {
  return (
    <div className="card p-3.5 text-center">
      <div className={`text-2xl font-bold ${tone}`} data-testid={testid}>
        {value}
      </div>
      <div className="mt-0.5 text-[11px] leading-tight text-slate-400">{label}</div>
    </div>
  );
}
