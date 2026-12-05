import { apiUser, fail, json, readJson } from '@/lib/api';
import { accessInfo } from '@/lib/auth';
import { ERRORS_BATCH } from '@/lib/engine';
import { claimFreeErrorsBatch, submitErrors } from '@/lib/repo/progress';

export const dynamic = 'force-dynamic';

export async function POST(req: Request) {
  const a = await apiUser({ mutating: true });
  if ('res' in a) return a.res;
  const body = await readJson(req);
  if (!(await accessInfo(a.user)).paid) {
    // без подписки доступен один бесплатный разбор: одна пачка из 5 вопросов
    if (!(await claimFreeErrorsBatch(a.user.id))) return fail(402, 'payment_required');
    return json(await submitErrors(a.user.id, body?.answers, { max: ERRORS_BATCH }));
  }
  return json(await submitErrors(a.user.id, body?.answers));
}
