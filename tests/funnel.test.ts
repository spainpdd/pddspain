import { describe, it, expect, beforeEach, afterEach, vi } from 'vitest';

vi.mock('server-only', () => ({}));

import type { Db } from '../lib/db';
import { makeDb, makeUser, seedContent } from './helpers';
import { getFunnel, markPayViewed } from '../lib/repo/funnel';
import { followUpLink, followUpMessage } from '../lib/funnel-message';

let db: Db;
beforeEach(async () => { db = await makeDb(); });
afterEach(async () => { await db.close(); });

const answer = async (uid: string, qid: string) =>
  db.query(`insert into answer_log (user_id, question_id, chosen, correct, context) values ($1,$2,'a',true,'test')`, [uid, qid]);

describe('сообщение тем, кто не оплатил', () => {
  it('текст на языке человека, ссылка только при наличии @username', () => {
    expect(followUpMessage('Катя Воронина', 'ru')).toMatch(/^Здравствуйте, Катя!/);
    expect(followUpMessage('Lilit Gabrielyan', 'hy')).toContain('Lilit');
    expect(followUpMessage(null, 'zh')).toMatch(/^你好！/);
    const text = followUpMessage('Катя', 'ru');
    const link = followUpLink('@katya_v', text)!;
    expect(link.startsWith('https://t.me/katya_v?text=')).toBe(true);
    expect(decodeURIComponent(link.split('text=')[1])).toBe(text);
    expect(followUpLink(null, text)).toBeNull();
    expect(followUpLink('a b', text)).toBeNull();
  });
});

describe('воронка: платный тест и разбивки', () => {
  it('«упёрся в платный тест» ставится только с ?from=paywall и один раз', async () => {
    const a = await makeUser();
    const b = await makeUser();
    await markPayViewed(a.id, false); // просто зашёл на оплату из меню
    await markPayViewed(b.id, true);
    await markPayViewed(b.id, false); // повторное открытие не стирает метку
    const rows = await db.query('select id, paywall_hit_at, pay_viewed_at from profiles where id in ($1,$2)', [a.id, b.id]);
    const byId = Object.fromEntries(rows.map((r: any) => [r.id, r]));
    expect(byId[a.id].paywall_hit_at).toBeNull();
    expect(byId[a.id].pay_viewed_at).toBeTruthy();
    expect(byId[b.id].paywall_hit_at).toBeTruthy();
    const f = await getFunnel(30);
    expect(f.steps.map((s) => s.key)).toEqual(['registered', 'answered', 'tests3', 'viewed', 'started', 'paid']);
    expect(f.steps.map((s) => s.count)).toEqual([2, 2, 2, 2, 0, 0]);
    expect(f.steps[3].note).toBe('из них упёрлись в платный тест: 1');
  });

  it('разбивка по языкам и по источнику', async () => {
    const ru = await makeUser();
    const hy = await makeUser();
    const hy2 = await makeUser();
    await db.query(`update profiles set trans_lang = 'hy' where id in ($1,$2)`, [hy.id, hy2.id]);
    await db.query(`update profiles set referred_by = $2 where id = $1`, [hy2.id, ru.id]);
    await db.query(`insert into prodamus_orders (user_id, sum_rub, status, paid_at) values ($1, 100, 'paid', now())`, [hy2.id]);
    const f = await getFunnel(0);
    const lang = Object.fromEntries(f.byLang.map((s) => [s.key, s.counts]));
    expect(lang.ru[0]).toBe(1);
    expect(lang.hy[0]).toBe(2);
    expect(lang.hy[5]).toBe(1);
    const src = Object.fromEntries(f.bySource.map((s) => [s.key, s.counts]));
    expect(src.referral[0]).toBe(1);
    expect(src.referral[5]).toBe(1);
    expect(src.direct[0]).toBe(2);
    expect(src.direct[5]).toBe(0);
  });
});

describe('воронка в админке', () => {
  it('считает шаги по когорте, каждый шаг включает тех, кто ушёл дальше', async () => {
    const ids = await seedContent(db, { tests: 3, size: 2 });
    const qid = ids[0][0];
    const a = await makeUser(); // только зарегистрировался
    const b = await makeUser(); // решал
    const c = await makeUser(); // 3 теста + открыл оплату
    const d = await makeUser(); // нажал «Оплатить», не заплатил
    const e = await makeUser(); // оплатил, страницу оплаты не помечали
    const adm = await makeUser(); // админ не в счёте
    await db.query(`update profiles set is_admin = true where id = $1`, [adm.id]);
    await answer(b.id, qid);
    for (const n of [1, 2, 3]) await db.query(`insert into test_progress (user_id, test_number, attempts) values ($1,$2,1)`, [c.id, n]);
    await markPayViewed(c.id);
    await markPayViewed(c.id); // повтор ничего не меняет
    await db.query(`insert into prodamus_orders (user_id, sum_rub) values ($1, 100)`, [d.id]);
    await db.query(`insert into prodamus_orders (user_id, sum_rub, status, paid_at) values ($1, 100, 'paid', now())`, [e.id]);
    await db.query(`insert into prodamus_orders (user_id, sum_rub, is_test) values ($1, 100, true)`, [a.id]); // тестовый счёт не считается

    const f = await getFunnel(30);
    expect(f.steps.map((s) => s.count)).toEqual([5, 4, 3, 3, 2, 1]);
    expect(f.abandoned.map((x) => x.id)).toEqual([d.id]);
    expect(f.abandoned[0].trans_lang).toBe('ru');
    expect((await getFunnel(0)).steps[0].count).toBe(5);
  });

  it('возврат убирает оплату из воронки; старые регистрации не попадают в короткий период', async () => {
    const u = await makeUser();
    const old = await makeUser();
    await db.query(`update profiles set created_at = now() - interval '60 days' where id = $1`, [old.id]);
    await db.query(`insert into prodamus_orders (user_id, sum_rub, status, paid_at, refunded_at) values ($1, 100, 'paid', now(), now())`, [u.id]);
    const f = await getFunnel(30);
    expect(f.steps[0].count).toBe(1);
    expect(f.steps[5].count).toBe(0);
    expect(f.steps[4].count).toBe(1);
    expect((await getFunnel(0)).steps[0].count).toBe(2);
  });
});
