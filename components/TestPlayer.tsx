'use client';

import { useCallback, useRef, useState } from 'react';
import { useRouter } from 'next/navigation';
import { CheckCircle2, XCircle, AlertTriangle } from 'lucide-react';
import type { AnswerMap, PlayerQuestion, StudyLang, SubmitResult, TestCategory, TransLang } from '@/lib/types';
import { MAX_ERRORS } from '@/lib/engine';
import { useT } from './UiProvider';
import Runner, { clearSaved, type LangState } from './Runner';

interface Props {
  mode: 'test' | 'errors';
  category?: TestCategory;
  testNumber?: number;
  questions: PlayerQuestion[];
  settings: { study: StudyLang; trans: TransLang; auto: boolean };
  /** Номер, который видит пользователь (сквозной в общем списке); по умолчанию — testNumber */
  displayNumber?: number;
  /** Что предложить после сданного теста: следующий тест, проверка (закрепление) или ничего */
  after?: AfterTest;
  /** Админ: свободно листать вопросы (назад/вперёд/к номеру), без обязательных ответов */
  adminNav?: boolean;
  /** Режим «ошибки» без подписки: единственная бесплатная пачка; после неё показываем переход на оплату */
  freeErrors?: boolean;
}

export type AfterTest =
  | { kind: 'test'; category: TestCategory; number: number; display: number }
  | { kind: 'check'; milestone: number; final: boolean }
  | null;

type Phase = 'play' | 'submitting' | 'result' | 'review' | 'reviewSaving' | 'reviewDone' | 'errorsResult';

async function post(url: string, body: unknown) {
  const res = await fetch(url, { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify(body) });
  const data = await res.json().catch(() => ({}));
  if (!res.ok) throw new Error(data.error || `Ошибка ${res.status}`);
  return data;
}

export default function TestPlayer({ mode, category, testNumber, questions, settings, displayNumber, after = null, adminNav = false, freeErrors = false }: Props) {
  const router = useRouter();
  const t = useT();
  const [lang, setLang] = useState<LangState>({ study: settings.study, trans: settings.trans, showTrans: settings.auto });
  const [phase, setPhase] = useState<Phase>('play');
  const [result, setResult] = useState<SubmitResult | null>(null);
  const [errorsSummary, setErrorsSummary] = useState<{ correct: number; wrong: number; remaining: number; questions: number } | null>(null);
  const [run, setRun] = useState(0); // меняется при «Пройти заново», чтобы сбросить Runner
  const [err, setErr] = useState<string | null>(null);
  const [loadingMore, setLoadingMore] = useState(false);
  const [reviewQs, setReviewQs] = useState<PlayerQuestion[]>([]);
  const lastAnswers = useRef<AnswerMap>({});

  const key = mode === 'test' ? `dgt:run:test:${category}:${testNumber}` : undefined;
  const shownNumber = displayNumber ?? testNumber;
  const label = mode === 'test' ? t('Тест {n}', { n: shownNumber ?? '' }) : freeErrors ? t('Ошибки · бесплатный разбор') : t('Ошибки');
  const [askExit, setAskExit] = useState(false);

  const changeLang = useCallback((l: LangState) => {
    setLang(l);
    // язык изучения и перевода запоминаем в профиле (без ожидания ответа)
    fetch('/api/me', { method: 'PATCH', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ study_lang: l.study, trans_lang: l.trans }) }).catch(() => {});
  }, []);

  const exit = () => router.push(mode === 'test' ? '/test' : '/dashboard');

  /** Крестик в тесте: если уже есть ответы — спрашиваем, сохранить ход или удалить и начать с начала */
  const requestExit = () => {
    if (mode !== 'test' || !key) return exit();
    let hasAnswers = false;
    try {
      const saved = JSON.parse(localStorage.getItem(key) || 'null');
      hasAnswers = !!saved && Object.keys(saved.answers ?? {}).length > 0;
    } catch {}
    if (hasAnswers) setAskExit(true);
    else exit();
  };
  const exitKeep = () => exit();
  const exitDiscard = () => {
    clearSaved(key);
    exit();
  };

  const finishMain = useCallback(
    async (answers: AnswerMap) => {
      lastAnswers.current = answers;
      setErr(null);
      setPhase('submitting');
      try {
        if (mode === 'test') {
          const r: SubmitResult = await post(`/api/tests/${category}/${testNumber}/submit`, { answers });
          clearSaved(key);
          setResult(r);
          setPhase('result');
        } else {
          const r = await post('/api/errors/submit', { answers });
          setErrorsSummary(r);
          setPhase('errorsResult');
        }
        // в режиме ошибок страницу не обновляем: новая пачка подгрузится по кнопке «Ещё»
        if (mode === 'test') router.refresh();
      } catch (e: any) {
        setErr(e.message);
        setPhase('play');
      }
    },
    [mode, category, testNumber, key, router],
  );

  const finishReview = useCallback(
    async (answers: AnswerMap) => {
      setPhase('reviewSaving');
      try {
        await post(`/api/tests/${category}/${testNumber}/review`, { answers });
      } catch {
        /* журнал повторного решения не критичен */
      }
      if (result?.passed) {
        setPhase('reviewDone');
        router.refresh();
      } else {
        // тест не сдан: после разбора ошибок сразу к плиткам тестов (а не обратно на «слишком много ошибок»)
        router.push('/test');
        router.refresh();
      }
    },
    [category, testNumber, result, router],
  );

  const startReview = () => {
    if (!result) return;
    const wrong = new Set(result.wrongIds);
    setReviewQs(questions.filter((q) => wrong.has(q.id)));
    setPhase('review');
  };

  const retry = () => {
    clearSaved(key);
    setResult(null);
    setRun((n) => n + 1);
    setPhase('play');
  };

  const goNext = () =>
    router.push(after?.kind === 'test' ? `/test/${after.category}/${after.number}` : after?.kind === 'check' ? `/test/check/${after.milestone}` : '/test');
  const nextLabel =
    after?.kind === 'test' ? t('Тест {n}', { n: after.display }) : after?.kind === 'check' ? (after.final ? t('Финальная проверка') : t('Пройти проверку')) : t('К списку тестов');

  if (phase === 'play' || phase === 'submitting') {
    return (
      <>
        <Runner
          key={run}
          questions={questions}
          lang={lang}
          onLang={changeLang}
          onFinish={finishMain}
          onExit={requestExit}
          countErrors={mode === 'test'}
          label={label}
          persistKey={key}
          finishLabel={mode === 'test' ? t('Завершить тест') : t('Готово')}
          freeNav={adminNav}
        />
        {phase === 'submitting' && <Overlay>{t('Проверяем результат…')}</Overlay>}
        {askExit && phase === 'play' && (
          <div className="fixed inset-0 z-[80] flex items-end justify-center bg-black/50 backdrop-blur-sm sm:items-center" role="dialog" aria-modal="true" data-testid="exit-dialog">
            <div className="w-full max-w-md rounded-t-3xl bg-white p-5 pb-8 shadow-2xl sm:rounded-3xl">
              <h2 className="text-lg font-bold">{t('Выйти из теста?')}</h2>
              <p className="mt-1 text-sm text-slate-500">{t('Что сделать с вашими ответами в этом тесте?')}</p>
              <div className="mt-5 space-y-2.5">
                <button className="btn btn-primary w-full" onClick={exitKeep} data-testid="exit-keep">
                  {t('Сохранить и продолжить позже')}
                </button>
                <button className="btn btn-ghost w-full text-red-600" onClick={exitDiscard} data-testid="exit-discard">
                  {t('Удалить ответы, начать с начала')}
                </button>
                <button className="btn btn-ghost w-full" onClick={() => setAskExit(false)} data-testid="exit-cancel">
                  {t('Остаться в тесте')}
                </button>
              </div>
            </div>
          </div>
        )}
        {err && (
          <div className="fixed inset-x-4 top-16 z-[60] mx-auto max-w-lg rounded-xl bg-red-600 px-4 py-3 text-sm text-white" role="alert">
            {err}. {t('Ответы сохранены — нажмите «{btn}» ещё раз.', { btn: mode === 'test' ? t('Завершить тест') : t('Готово') })}
          </div>
        )}
      </>
    );
  }

  if (phase === 'review' || phase === 'reviewSaving') {
    return (
      <>
        <Runner key={`review-${reviewQs.length}`} questions={reviewQs} lang={lang} onLang={changeLang} onFinish={finishReview} onExit={() => setPhase('result')} label={t('Разбор ошибок')} finishLabel={t('Готово')} />
        {phase === 'reviewSaving' && <Overlay>{t('Сохраняем…')}</Overlay>}
      </>
    );
  }

  if (phase === 'errorsResult' && errorsSummary && freeErrors) {
    const s = errorsSummary;
    return (
      <Screen>
        <div className="text-5xl">{s.wrong === 0 ? '🎉' : '💪'}</div>
        <h1 className="mt-4 text-2xl font-bold">{s.wrong === 0 ? t('Все верно!') : t('Пачка разобрана')}</h1>
        <p className="mt-2 max-w-xs text-slate-400" data-testid="errors-summary">
          {t('Верно {a} из {b}.', { a: s.correct, b: s.correct + s.wrong })}
          {s.remaining > 0 && ' ' + t('В разделе ошибок остаётся ещё {n} {reps}.', { n: s.remaining, reps: t.plural(s.remaining, 'повторение|повторения|повторений') })}
        </p>
        <p className="mt-4 max-w-xs text-slate-700" data-testid="free-errors-paywall">
          {t('Это был бесплатный разбор. Раздел «Ошибки» полностью откроется после покупки подписки.')}
        </p>
        <div className="mt-8 w-full max-w-xs space-y-3">
          <button className="btn btn-primary w-full" data-testid="free-errors-pay" onClick={() => router.push('/pay')}>{t('Открыть доступ')}</button>
          <button className="btn btn-ghost w-full" onClick={() => router.push('/dashboard')}>{t('На главную')}</button>
        </div>
      </Screen>
    );
  }

  if (phase === 'errorsResult' && errorsSummary) {
    const s = errorsSummary;
    return (
      <Screen>
        <div className="text-5xl">{s.wrong === 0 ? '🎉' : '💪'}</div>
        <h1 className="mt-4 text-2xl font-bold">{s.wrong === 0 ? t('Все верно!') : t('Продолжаем разбор')}</h1>
        <p className="mt-2 text-slate-400" data-testid="errors-summary">
          {t('Верно {a} из {b}.', { a: s.correct, b: s.correct + s.wrong })}{' '}
          {s.remaining > 0
            ? t('Осталось {n} {reps} по {q} {qs}.', { n: s.remaining, reps: t.plural(s.remaining, 'повторение|повторения|повторений'), q: s.questions, qs: t.plural(s.questions, 'вопросу|вопросам|вопросам') })
            : t('Раздел ошибок пуст — так держать!')}
        </p>
        <div className="mt-8 w-full max-w-xs space-y-3">
          {s.remaining > 0 && (
            <button className="btn btn-primary w-full" data-testid="more-errors" onClick={() => { setLoadingMore(true); router.refresh(); }}>
              {t('Ещё {n}', { n: Math.min(5, s.questions) })}
            </button>
          )}
          <button className="btn btn-ghost w-full" onClick={() => router.push('/dashboard')}>{t('На главную')}</button>
        </div>
        {loadingMore && <Overlay>{t('Загружаем…')}</Overlay>}
      </Screen>
    );
  }

  if (phase === 'reviewDone' && result) {
    return (
      <Screen>
        <CheckCircle2 size={64} className="text-green-500" />
        <h1 className="mt-4 text-2xl font-bold">{t('Тест {n} сдан', { n: shownNumber ?? '' })}</h1>
        <p className="mt-2 max-w-xs text-slate-400">{t('Ошибки сохранены в раздел «Ошибки» — вы вернётесь к ним позже.')}</p>
        <Actions>
          <button className="btn btn-primary w-full" onClick={goNext}>{nextLabel}</button>
          <button className="btn btn-ghost w-full" onClick={() => router.push('/test')}>{t('К списку тестов')}</button>
        </Actions>
      </Screen>
    );
  }

  if (result) {
    const r = result;
    return (
      <Screen>
        {r.outcome === 'perfect' && <CheckCircle2 size={64} className="text-green-500" />}
        {r.outcome === 'pass_review' && <AlertTriangle size={64} className="text-amber-500" />}
        {r.outcome === 'fail' && <XCircle size={64} className="text-red-500" />}
        <h1 className="mt-4 text-2xl font-bold" data-testid="result-title">
          {r.outcome === 'perfect' && t('Без ошибок!')}
          {r.outcome === 'pass_review' && t('Тест сдан')}
          {r.outcome === 'fail' && t('Слишком много ошибок')}
        </h1>
        <p className="mt-2 max-w-xs text-slate-400" data-testid="result-text">
          {r.outcome === 'perfect' && `${t('Все {n} ответов верны.', { n: r.total })} ${after?.kind === 'check' ? (after.final ? t('Дальше — финальная проверка.') : t('Дальше — проверка: закрепим пройденное.')) : t('Следующий тест открыт.')}`}
          {r.outcome === 'pass_review' && t('Ошибок: {n}. Они уже в разделе «Ошибки» — давайте разберём их прямо сейчас.', { n: r.errors })}
          {r.outcome === 'fail' && t('Ошибок: {n} из {total}. Чтобы открыть следующий тест, нужно не больше {max}.', { n: r.errors, total: r.total, max: MAX_ERRORS })}
        </p>
        <Actions>
          {r.outcome === 'perfect' && <button className="btn btn-primary w-full" onClick={goNext}>{nextLabel}</button>}
          {r.outcome === 'pass_review' && <button className="btn btn-primary w-full" onClick={startReview}>{t('Решить ошибки')} ({r.errors})</button>}
          {r.outcome === 'fail' && (
            <>
              <button className="btn btn-primary w-full" onClick={retry}>{t('Пройти заново')}</button>
              <button className="btn btn-ghost w-full" onClick={startReview}>{t('Разобрать ошибки')} ({r.errors})</button>
            </>
          )}
          <button className="btn btn-ghost w-full" onClick={() => router.push('/test')}>{t('К списку тестов')}</button>
        </Actions>
      </Screen>
    );
  }
  return null;
}

function Screen({ children }: { children: React.ReactNode }) {
  return <div className="fixed inset-0 z-50 flex flex-col items-center justify-center bg-ink px-6 text-center">{children}</div>;
}
function Actions({ children }: { children: React.ReactNode }) {
  return <div className="mt-8 w-full max-w-xs space-y-3">{children}</div>;
}
function Overlay({ children }: { children: React.ReactNode }) {
  return <div className="fixed inset-0 z-[70] flex items-center justify-center bg-black/70 text-white backdrop-blur-sm">{children}</div>;
}
