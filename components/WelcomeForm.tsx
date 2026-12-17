'use client';

import { useMemo, useState } from 'react';
import { useRouter } from 'next/navigation';
import { makeT, type UiLang } from '@/lib/ui-i18n';
import type { StudyLang } from '@/lib/types';
import { cn } from '@/lib/utils';

const UI_LANGS: { id: UiLang; label: string }[] = [
  { id: 'ru', label: 'Русский' },
  { id: 'hy', label: 'Հայերեն' },
  { id: 'zh', label: '中文' },
];

/** Первый вход: на каком языке сдаёшь, на каком языке приложение и перевод, нужен ли перевод. Потом всё меняется в профиле. */
export default function WelcomeForm({ initialLang }: { initialLang: UiLang }) {
  const router = useRouter();
  const [lang, setLang] = useState<UiLang>(initialLang);
  const [study, setStudy] = useState<StudyLang>('es');
  const [translate, setTranslate] = useState(true);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState(false);
  const t = useMemo(() => makeT(lang), [lang]);
  const seg = (active: boolean) => cn('flex-1 rounded-lg py-2.5 text-sm font-semibold transition', active ? 'bg-brand-600 text-white' : 'text-slate-400');

  async function save() {
    setBusy(true);
    setError(false);
    try {
      const res = await fetch('/api/me', {
        method: 'PATCH',
        headers: { 'content-type': 'application/json' },
        body: JSON.stringify({ study_lang: study, trans_lang: lang, no_translation: !translate, auto_translate: translate, onboarded: true }),
      });
      if (!res.ok) throw new Error('save_failed');
      router.replace('/dashboard');
      router.refresh();
    } catch {
      setError(true);
      setBusy(false);
    }
  }

  return (
    <div className="space-y-6" data-testid="welcome">
      <div>
        <h1 className="text-2xl font-bold">{t('Добро пожаловать!')}</h1>
        <p className="mt-1 text-sm text-slate-500">{t('Две быстрые настройки. Потом всё можно поменять в профиле.')}</p>
      </div>

      <section>
        <h2 className="mb-2 text-sm font-semibold text-slate-400">{t('На каком языке будете сдавать экзамен?')}</h2>
        <div className="card p-1.5">
          <div className="flex gap-1 rounded-xl bg-ink p-1" role="radiogroup" aria-label={t('На каком языке будете сдавать экзамен?')}>
            {(['es', 'en'] as StudyLang[]).map((l) => (
              <button key={l} type="button" role="radio" aria-checked={study === l} className={seg(study === l)} onClick={() => setStudy(l)} data-testid={`welcome-study-${l}`}>
                {l === 'es' ? 'Español' : 'English'}
              </button>
            ))}
          </div>
        </div>
      </section>

      <section>
        <h2 className="mb-2 text-sm font-semibold text-slate-400">{t('Язык интерфейса и перевода')}</h2>
        <div className="card space-y-4 p-4">
          <div className="flex gap-1 rounded-xl bg-ink p-1" role="radiogroup" aria-label={t('Язык интерфейса и перевода')}>
            {UI_LANGS.map((l) => (
              <button key={l.id} type="button" role="radio" aria-checked={lang === l.id} className={seg(lang === l.id)} onClick={() => setLang(l.id)} data-testid={`welcome-lang-${l.id}`}>
                {l.label}
              </button>
            ))}
          </div>
          <button type="button" role="switch" aria-checked={translate} onClick={() => setTranslate(!translate)} className="flex w-full items-center justify-between gap-3 text-left text-sm" data-testid="welcome-translate">
            <span>
              {t('Переводить вопросы на этот язык')}
              <span className="mt-0.5 block text-xs text-slate-500">{t('Выключите, если учите только на испанском или английском.')}</span>
            </span>
            <span className={cn('h-6 w-11 shrink-0 rounded-full p-0.5 transition', translate ? 'bg-brand-600' : 'bg-slate-300')}>
              <span className={cn('block h-5 w-5 rounded-full bg-white transition', translate && 'translate-x-5')} />
            </span>
          </button>
        </div>
      </section>

      {error && <p className="text-sm text-red-600" role="alert">{t('Не удалось сохранить. Попробуйте ещё раз.')}</p>}
      <button type="button" className="btn btn-primary w-full" onClick={save} disabled={busy} data-testid="welcome-start">
        {busy ? t('Сохраняем…') : t('Начать')}
      </button>
    </div>
  );
}
