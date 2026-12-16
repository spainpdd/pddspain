import { describe, expect, it } from 'vitest';
import { readdirSync, readFileSync, statSync } from 'node:fs';
import { join } from 'node:path';
import { makeT, uiLangOf } from '@/lib/ui-i18n';
import { UI_HY } from '@/lib/ui-dict-hy';
import { UI_ZH } from '@/lib/ui-dict-zh';
import { PAY_FEATURES, PLANS } from '@/lib/plans';
import { REPORT_REASONS } from '@/lib/reports';
import { DGT_BUYER_NOTICE_RU } from '@/lib/legal-notes';
import { CHARGE_NOTE_KEY, chargeNote } from '@/lib/currency';

const ROOT = process.cwd();
const walk = (dir: string, out: string[] = []) => {
  for (const f of readdirSync(dir)) {
    const p = join(dir, f);
    if (statSync(p).isDirectory()) walk(p, out);
    else if (/\.tsx?$/.test(f)) out.push(p);
  }
  return out;
};

/** Ключи, заданные литералами: t('…'), tr('…'), t.plural(n, '…') — только в клиентской части приложения */
function literalKeys(): string[] {
  const files = [...walk(join(ROOT, 'app/(app)')), ...walk(join(ROOT, 'components')).filter((f) => !f.includes('/admin/')), join(ROOT, 'lib/currency.ts')];
  const keys = new Set<string>();
  const re = /(?<![\w.])(?:t|tr)\(\s*'((?:[^'\\]|\\.)*)'/g;
  const rePlural = /\.plural\([^,]+,\s*'((?:[^'\\]|\\.)*)'/g;
  for (const f of files) {
    const s = readFileSync(f, 'utf8');
    for (const m of s.matchAll(re)) keys.add(m[1].replace(/\\'/g, "'"));
    for (const m of s.matchAll(rePlural)) keys.add(m[1].replace(/\\'/g, "'"));
  }
  return [...keys];
}

const NAV = ['Главная', 'Тесты', 'Ошибки', 'Полезно', 'Профиль'];
const THEME = ['Авто', 'Светлая', 'Тёмная'];
const dynamicKeys = [...NAV, ...THEME, ...PLANS.map((p) => p.title), ...PAY_FEATURES, ...REPORT_REASONS.map((r) => r.label), DGT_BUYER_NOTICE_RU, CHARGE_NOTE_KEY];
const placeholders = (s: string) => (s.match(/\{\w+\}/g) ?? []).sort().join(',');

describe('перевод интерфейса (hy, zh)', () => {
  const keys = [...new Set([...literalKeys().filter((k) => k !== 'es'), ...dynamicKeys])];

  it('нашлись ключи', () => expect(keys.length).toBeGreaterThan(150));

  for (const [name, dict] of [['hy', UI_HY], ['zh', UI_ZH]] as const) {
    it(`${name}: переведены все тексты`, () => {
      expect(keys.filter((k) => !dict[k])).toEqual([]);
    });
    it(`${name}: подстановки {…} совпадают с русским`, () => {
      expect(keys.filter((k) => placeholders(k) !== placeholders(dict[k] ?? ''))).toEqual([]);
    });
    it(`${name}: нет лишних записей`, () => {
      expect(Object.keys(dict).filter((k) => !keys.includes(k))).toEqual([]);
    });
  }

  it('makeT: подстановки и склонения', () => {
    const ru = makeT('ru'), hy = makeT('hy');
    expect(ru('Привет, {name}', { name: 'Гар' })).toBe('Привет, Гар');
    expect(hy('Привет, {name}', { name: 'Գար' })).toBe('Բարև, Գար');
    expect(ru.plural(1, 'день|дня|дней')).toBe('день');
    expect(ru.plural(3, 'день|дня|дней')).toBe('дня');
    expect(ru.plural(11, 'день|дня|дней')).toBe('дней');
    expect(ru.plural(21, 'день|дня|дней')).toBe('день');
    expect(hy.plural(5, 'день|дня|дней')).toBe('օր');
    expect(makeT('zh').plural(5, 'день|дня|дней')).toBe('天');
    expect(ru('нет такого ключа')).toBe('нет такого ключа');
    expect(uiLangOf('zh')).toBe('zh');
    expect(uiLangOf('en')).toBe('ru');
  });

  it('chargeNote переводится', () => {
    const p = { rub: 1234 } as any;
    expect(chargeNote(p, 'EUR', makeT('zh'))).toContain('支付以卢布结算');
    expect(chargeNote(p, 'RUB', makeT('zh'))).toBeNull();
  });
});
