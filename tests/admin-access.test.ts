import { describe, it, expect, beforeEach, afterEach } from 'vitest';
import type { Db } from '../lib/db';
import { makeDb, seedContent, makeUser } from './helpers';
import { getCourse } from '../lib/repo/content';

let db: Db;
beforeEach(async () => {
  db = await makeDb();
  await seedContent(db, { tests: 3 });
});
afterEach(async () => {
  await db.close();
});

describe('админ: все тесты открыты', () => {
  it('обычный пользователь проходит тесты по очереди, админ видит все открытыми', async () => {
    const user = await makeUser();
    const admin = await makeUser();
    await db.query('update profiles set is_admin = true where id = $1', [admin.id]);

    const u = (await getCourse(user.id)).tests.map((t) => t.status);
    expect(u).toEqual(['available', 'locked', 'locked']);

    const a = (await getCourse(admin.id)).tests.map((t) => t.status);
    expect(a).toEqual(['available', 'available', 'available']);
  });
});
