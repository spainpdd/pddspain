import { describe, it, expect, beforeEach, afterEach } from 'vitest';
import type { Db } from '../lib/db';
import { makeDb, makeUser } from './helpers';
import { saveQuestion, getQuestionFull } from '../lib/repo/admin';
import { updateSettings, getProfile } from '../lib/repo/users';
import { loadPlayerQuestions } from '../lib/repo/content';
import { validateDoc } from '../lib/questions-io';
import { questionText } from '../lib/telegram';
import { LANGS } from '../lib/types';

let db: Db;
beforeEach(async () => { db = await makeDb(); });
afterEach(async () => { await db.close(); });

const es = { text: 'Pregunta', a: 'A1', b: 'B1', c: 'C1' };
const zh = { text: '问题', a: '甲', b: '乙', c: '丙' };

describe('китайский (zh) как язык перевода', () => {
  it('zh входит в список языков', () => {
    expect(LANGS).toContain('zh');
  });

  it('профиль принимает trans_lang = zh (миграция 020 расширила проверку)', async () => {
    const u = await makeUser();
    const p = await updateSettings(u.id, { trans_lang: 'zh' });
    expect(p?.trans_lang).toBe('zh');
    expect((await getProfile(u.id))?.trans_lang).toBe('zh');
  });

  it('база не принимает посторонний язык профиля', async () => {
    const u = await makeUser();
    await expect(db.query(`update profiles set trans_lang = 'xx' where id = $1`, [u.id])).rejects.toBeTruthy();
  });

  it('вопрос сохраняется и читается с zh; плеер получает китайский перевод', async () => {
    const id = await saveQuestion({ correct: 'a', rights_status: 'own', is_active: true, i18n: { es, zh } } as any);
    const full = await getQuestionFull(id);
    expect(full?.translations.zh?.text).toBe('问题');
    const [pq] = await loadPlayerQuestions([{ id, correct: 'a', image_url: null, topic: null }]);
    expect(pq.i18n.zh?.a).toBe('甲');
    expect(questionText(pq, 'zh')).toContain('问题');
  });

  it('правка вопроса в админке без поля zh НЕ стирает китайский перевод', async () => {
    const id = await saveQuestion({ correct: 'a', rights_status: 'own', is_active: true, i18n: { es, zh } } as any);
    await saveQuestion({ id, correct: 'b', rights_status: 'own', is_active: true, i18n: { es: { ...es, text: 'Pregunta 2' } } } as any);
    const full = await getQuestionFull(id);
    expect(full?.translations.es?.text).toBe('Pregunta 2');
    expect(full?.translations.zh?.text).toBe('问题');
  });

  it('импорт принимает язык zh', () => {
    const r = validateDoc({ questions: [{ correct: 'a', i18n: { es, zh } }] });
    expect(r.errors).toEqual([]);
    expect(Object.keys(r.questions[0].i18n).sort()).toEqual(['es', 'zh']);
  });
});
