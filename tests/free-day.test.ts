import { describe, it, expect, beforeEach, afterEach } from 'vitest';
import type { Db } from '../lib/db';
import { makeDb, seedContent, makeUser, answersWithErrors } from './helpers';
import { claimFreeErrorsBatch, getErrorBatch, getFreeDayState, registerFreeAccess, submitErrors, submitTest } from '../lib/repo/progress';
import { canOpenTest, freeTestsLeft, ERRORS_BATCH, type FreeAccess } from '../lib/engine';
import { getProfile } from '../lib/repo/users';
import { madridDateKey } from '../lib/engine';

let db: Db;
let ids: string[][];
beforeEach(async () => {
  db = await makeDb();
  ids = await seedContent(db, { tests: 2 });
});
afterEach(async () => {
  await db.close();
});

async function accFor(userId: string): Promise<FreeAccess> {
  const s = await getFreeDayState(userId);
  return { paid: false, todayFreeTests: s.tests, freeDailyLimit: s.limit };
}

describe('бесплатные тесты по дням', () => {
  it('новый пользователь: первый день — 3 теста, четвёртый не фиксируется', async () => {
    const u = await makeUser();
    expect(await getFreeDayState(u.id)).toEqual({ tests: [], limit: 3, firstDay: true });
    for (const n of [1, 2, 3]) {
      const acc = await accFor(u.id);
      expect(canOpenTest({ display: n, status: 'available' }, acc)).toBe(true);
      await registerFreeAccess(u.id, { display: n, status: 'available' }, acc);
    }
    const after = await accFor(u.id);
    expect(after.todayFreeTests).toEqual([1, 2, 3]);
    expect(freeTestsLeft(after)).toBe(0);
    expect(canOpenTest({ display: 4, status: 'available' }, after)).toBe(false);
    // даже если фиксацию вызвали принудительно, сверх лимита запись не добавляется
    await registerFreeAccess(u.id, { display: 4, status: 'available' }, after);
    expect((await accFor(u.id)).todayFreeTests).toEqual([1, 2, 3]);
  });

  it('повторный вход в тот же тест не расходует лимит', async () => {
    const u = await makeUser();
    const acc = await accFor(u.id);
    await registerFreeAccess(u.id, { display: 1, status: 'available' }, acc);
    await registerFreeAccess(u.id, { display: 1, status: 'available' }, await accFor(u.id));
    expect((await accFor(u.id)).todayFreeTests).toEqual([1]);
  });

  it('сданный тест (повторение) лимит не расходует', async () => {
    const u = await makeUser();
    await registerFreeAccess(u.id, { display: 2, status: 'passed' }, await accFor(u.id));
    expect((await accFor(u.id)).todayFreeTests).toEqual([]);
  });

  it('со следующего дня лимит — один тест в день', async () => {
    const u = await makeUser();
    // в прошлом пользователь уже начинал бесплатные тесты
    await db.query(`insert into daily_free_test (user_id, free_date, test_number) values ($1, '2020-01-01', 1), ($1, '2020-01-01', 2)`, [u.id]);
    const s = await getFreeDayState(u.id);
    expect(s).toEqual({ tests: [], limit: 1, firstDay: false });
    await registerFreeAccess(u.id, { display: 3, status: 'available' }, await accFor(u.id));
    const acc = await accFor(u.id);
    expect(acc.todayFreeTests).toEqual([3]);
    expect(canOpenTest({ display: 4, status: 'available' }, acc)).toBe(false);
    expect(canOpenTest({ display: 3, status: 'available' }, acc)).toBe(true);
  });

  it('первый день остаётся первым весь день (записи сегодняшней даты не считаются «ранее»)', async () => {
    const u = await makeUser();
    await db.query(`insert into daily_free_test (user_id, free_date, test_number) values ($1, $2, 1)`, [u.id, madridDateKey()]);
    expect(await getFreeDayState(u.id)).toMatchObject({ firstDay: true, limit: 3, tests: [1] });
  });
});

describe('один бесплатный разбор ошибок без подписки', () => {
  it('право использовать можно один раз', async () => {
    const u = await makeUser();
    expect((await getProfile(u.id))?.free_errors_used_at).toBeNull();
    expect(await claimFreeErrorsBatch(u.id)).toBe(true);
    expect((await getProfile(u.id))?.free_errors_used_at).not.toBeNull();
    expect(await claimFreeErrorsBatch(u.id)).toBe(false);
  });

  it('бесплатная пачка принимает не больше 5 вопросов за раз', async () => {
    const u = await makeUser();
    await submitTest(u.id, 'official', 1, answersWithErrors(ids[0], 8));
    const open = await db.query<{ question_id: string }>('select question_id from user_errors where user_id = $1 and pending > 0', [u.id]);
    expect(open.length).toBe(8);
    const answers = Object.fromEntries(open.map((r) => [r.question_id, 'a']));
    const r = await submitErrors(u.id, answers, { max: ERRORS_BATCH });
    expect(r.correct).toBe(ERRORS_BATCH);
    expect(r.remaining).toBe(3);
  });

  it('пачка для разбора доступна и без подписки (5 штук)', async () => {
    const u = await makeUser();
    await submitTest(u.id, 'official', 1, answersWithErrors(ids[0], 7));
    expect((await getErrorBatch(u.id)).length).toBe(ERRORS_BATCH);
  });
});
