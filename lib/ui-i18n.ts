/**
 * Интерфейс приложения (после входа) на русском, армянском и китайском.
 * Ключ — русский текст: так видно, что где написано, а если перевода нет, человек увидит русский, а не пустое место.
 * Подстановки — {name}. Склонения (ru) — ключ вида 'ответ|ответа|ответов'; у hy и zh в словаре одна форма.
 * Язык интерфейса = язык перевода из профиля (trans_lang). Полнота словарей проверяется тестом tests/ui-i18n.test.ts.
 */
import { UI_HY } from './ui-dict-hy';
import { UI_ZH } from './ui-dict-zh';

export type UiLang = 'ru' | 'hy' | 'zh';
export const UI_LANGS: UiLang[] = ['ru', 'hy', 'zh'];
export const uiLangOf = (x: unknown): UiLang => (x === 'hy' || x === 'zh' ? x : 'ru');

export type Vars = Record<string, string | number>;

export interface UiT {
  (key: string, vars?: Vars): string;
  lang: UiLang;
  /** Число + склонение: t.plural(5, 'ответ|ответа|ответов') → «ответов» (ru) / «պատասխան» (hy) / «个回答» (zh) */
  plural(n: number, forms: string): string;
}

const DICTS: Record<UiLang, Record<string, string>> = { ru: {}, hy: UI_HY, zh: UI_ZH };

function ruPlural(n: number, forms: string): string {
  const [one, few, many] = forms.split('|');
  const m10 = n % 10, m100 = n % 100;
  if (m10 === 1 && m100 !== 11) return one;
  if (m10 >= 2 && m10 <= 4 && (m100 < 12 || m100 > 14)) return few ?? many ?? one;
  return many ?? one;
}

const fill = (s: string, vars?: Vars) => (vars ? s.replace(/\{(\w+)\}/g, (m, k) => (k in vars ? String(vars[k]) : m)) : s);

export function makeT(lang: UiLang): UiT {
  const dict = DICTS[lang];
  const t = ((key: string, vars?: Vars) => fill(dict[key] ?? key, vars)) as UiT;
  t.lang = lang;
  t.plural = (n, forms) => (lang === 'ru' ? ruPlural(n, forms) : dict[forms] ?? ruPlural(n, forms));
  return t;
}
