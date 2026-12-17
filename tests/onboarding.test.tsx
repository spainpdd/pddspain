import { describe, it, expect, beforeEach, afterEach, vi } from 'vitest';
import { renderToStaticMarkup } from 'react-dom/server';
import { readFileSync } from 'node:fs';

vi.mock('server-only', () => ({}));
vi.mock('next/navigation', () => ({ useRouter: () => ({ replace() {}, refresh() {}, push() {} }) }));

import type { Db } from '../lib/db';
import { makeDb, makeUser } from './helpers';
import { getProfile, updateSettings } from '../lib/repo/users';
import { explanationFor, questionText } from '../lib/telegram';
import Runner from '../components/Runner';
import WelcomeForm from '../components/WelcomeForm';
import type { PlayerQuestion } from '../lib/types';

let db: Db;
beforeEach(async () => { db = await makeDb(); });
afterEach(async () => { await db.close(); });

const q: PlayerQuestion = {
  id: 'q1', correct: 'a', image_url: null, topic: null,
  i18n: {
    es: { text: 'Pregunta', a: 'Si', b: 'No', c: '', explanation: 'Explicación ES' } as any,
    ru: { text: 'Текст-перевод', a: 'Да', b: 'Нет', c: '', explanation: 'Пояснение RU' } as any,
  },
};

describe('выбор языка при первом входе', () => {
  it('новый пользователь ещё не проходил выбор; сохранение отмечает это один раз', async () => {
    const u = await makeUser();
    expect(u.onboarded_at).toBeNull();
    expect(u.no_translation).toBe(false);
    const p1 = await updateSettings(u.id, { study_lang: 'en', trans_lang: 'hy', no_translation: true, auto_translate: false, onboarded: true });
    expect(p1).toMatchObject({ study_lang: 'en', trans_lang: 'hy', no_translation: true, auto_translate: false });
    expect(p1!.onboarded_at).toBeTruthy();
    const first = p1!.onboarded_at;
    const p2 = await updateSettings(u.id, { trans_lang: 'zh', onboarded: true });
    expect(p2!.onboarded_at).toBe(first);
    expect(p2!.no_translation).toBe(true); // остальное не затёрто
    expect((await getProfile(u.id))!.trans_lang).toBe('zh');
  });

  it('обычное сохранение настроек не считается прохождением выбора', async () => {
    const u = await makeUser();
    const p = await updateSettings(u.id, { notify: false });
    expect(p!.onboarded_at).toBeNull();
  });

  it('миграция 022 не трогает новых, но отмечает уже существующих', async () => {
    const old = await makeUser();
    await db.query('update profiles set onboarded_at = null where id = $1', [old.id]);
    const sql = readFileSync('supabase/migrations/022_onboarding_language.sql', 'utf8');
    await db.exec(sql);
    expect((await getProfile(old.id))!.onboarded_at).toBeTruthy();
  });
});

describe('без перевода', () => {
  it('Telegram: без перевода только оригинал и его пояснение', () => {
    expect(questionText(q, 'ru')).toContain('Текст-перевод');
    const only = questionText(q, null);
    expect(only).toContain('Pregunta');
    expect(only).not.toContain('Текст-перевод');
    expect(explanationFor(q, 'ru')).toBe('Пояснение RU');
    expect(explanationFor(q, null)).toBe('Explicación ES');
  });

  const lang = { study: 'es' as const, trans: 'ru' as const, showTrans: true };
  const render = (translate: boolean) =>
    renderToStaticMarkup(<Runner questions={[q]} lang={{ ...lang, showTrans: translate, translate }} onLang={() => {}} onFinish={() => {}} onExit={() => {}} />);

  it('в тесте одна кнопка перевода; при «без перевода» её нет и перевода не видно', () => {
    const withTr = render(true);
    expect(withTr).toContain('data-testid="trans-toggle"');
    expect(withTr).toContain('RU');
    expect(withTr).not.toContain('data-testid="trans-hy"');
    expect(withTr).not.toContain('data-testid="study-en"');
    expect(withTr).toContain('Текст-перевод'); // перевод показан
    const without = renderToStaticMarkup(<Runner questions={[q]} lang={{ ...lang, showTrans: true, translate: false }} onLang={() => {}} onFinish={() => {}} onExit={() => {}} />);
    expect(without).not.toContain('data-testid="trans-toggle"');
    expect(without).not.toContain('Текст-перевод');
    expect(without).toContain('Pregunta');
  });
});

describe('экран «Добро пожаловать»', () => {
  it('рисуется на языке лендинга, есть выбор языка экзамена, языка приложения и переключатель перевода', () => {
    const ru = renderToStaticMarkup(<WelcomeForm initialLang="ru" />);
    expect(ru).toContain('Добро пожаловать!');
    for (const id of ['welcome-study-es', 'welcome-study-en', 'welcome-lang-ru', 'welcome-lang-hy', 'welcome-lang-zh', 'welcome-translate', 'welcome-start']) expect(ru).toContain(`data-testid="${id}"`);
    expect(renderToStaticMarkup(<WelcomeForm initialLang="hy" />)).toContain('Բարի գալուստ');
    expect(renderToStaticMarkup(<WelcomeForm initialLang="zh" />)).toContain('欢迎');
  });
});
