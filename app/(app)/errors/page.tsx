import Link from 'next/link';
import { Lock } from 'lucide-react';
import { accessInfo, requireUser } from '@/lib/auth';
import { getErrorBatch } from '@/lib/repo/progress';
import { errorTotals } from '@/lib/repo/users';
import TestPlayer from '@/components/TestPlayer';
import { makeT, uiLangOf } from '@/lib/ui-i18n';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'Ошибки' };

export default async function ErrorsPage() {
  const user = await requireUser();
  const t = makeT(uiLangOf(user.trans_lang));
  const acc = await accessInfo(user);

  if (!acc.paid) {
    const used = !!user.free_errors_used_at;
    // единственный бесплатный разбор: одна пачка из 5 ошибок, затем раздел закрывается до подписки
    if (!used) {
      const free = await getErrorBatch(user.id);
      if (free.length) {
        return (
          <TestPlayer
            key={`free:${free.map((q) => q.id).join('')}`}
            mode="errors"
            questions={free}
            settings={{ study: user.study_lang, trans: user.trans_lang, auto: user.auto_translate, noTrans: user.no_translation }}
            freeErrors
          />
        );
      }
    }
    const { questions } = await errorTotals(user.id);
    return (
      <div>
        <h1 className="text-2xl font-bold">{t('Ошибки')}</h1>
        <div className="card mt-6 p-6 text-center" data-testid="errors-locked">
          <Lock className="mx-auto mb-3 text-slate-500" />
          {questions > 0 ? (
            <>
              <p className="text-4xl font-bold text-red-500" data-testid="errors-count">{questions}</p>
              <p className="mt-1 text-slate-700">{t('На разбор ждёт: {n} {q}', { n: questions, q: t.plural(questions, 'вопрос|вопроса|вопросов') })}</p>
              {used && <p className="mt-2 text-sm font-medium text-slate-700">{t('Бесплатная пачка из 5 ошибок уже использована.')}</p>}
              <p className="mt-2 text-sm text-slate-500">{t('Они сохранены. Раздел «Ошибки» полностью откроется после покупки подписки: система выдаёт ошибки пачками по 5 и возвращает, пока вы не ответите верно.')}</p>
            </>
          ) : (
            <>
              <p className="text-slate-700">{t('Раздел ошибок открывается с подпиской.')}</p>
              <p className="mt-1 text-sm text-slate-500">{t('Каждый неверный ответ запоминается. Они копятся здесь, а разобрать их можно после оформления подписки: система выдаёт ошибки пачками по 5.')}</p>
            </>
          )}
          <Link href="/pay" className="btn btn-primary mt-5">{t('Открыть доступ')}</Link>
        </div>
      </div>
    );
  }

  const batch = await getErrorBatch(user.id);
  if (!batch.length) {
    return (
      <div>
        <h1 className="text-2xl font-bold">{t('Ошибки')}</h1>
        <div className="card mt-6 p-6 text-center" data-testid="errors-empty">
          <div className="text-4xl">✨</div>
          <p className="mt-3 text-slate-700">{t('Ошибок пока нет.')}</p>
          <p className="mt-1 text-sm text-slate-500">{t('Как только вы неверно ответите на вопрос, он появится здесь.')}</p>
          <Link href="/test" className="btn btn-primary mt-5">{t('К тестам')}</Link>
        </div>
      </div>
    );
  }

  return (
    <TestPlayer
      key={`${batch.map((q) => q.id).join('')}:${Date.now()}`}
      mode="errors"
      questions={batch}
      settings={{ study: user.study_lang, trans: user.trans_lang, auto: user.auto_translate, noTrans: user.no_translation }}
    />
  );
}
