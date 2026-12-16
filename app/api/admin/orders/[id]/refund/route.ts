import { adminRoute } from '@/lib/admin-api';
import { fail, json, readJson } from '@/lib/api';
import { adminRefundOrder } from '@/lib/repo/refunds';

export const dynamic = 'force-dynamic';

/** Тело: { removeDays: boolean, reason?: string }. Деньги возвращаются в кабинете Prodamus; здесь — отметка и снятие дней. */
export const POST = (req: Request, { params }: { params: { id: string } }) =>
  adminRoute({}, async (admin) => {
    const b = await readJson(req);
    if (!/^\d{1,18}$/.test(params.id)) return fail(400, 'bad_request');
    const r = await adminRefundOrder(admin, params.id, { removeDays: b?.removeDays !== false, reason: b?.reason });
    return json({ ok: true, ...r });
  });
