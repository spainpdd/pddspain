'use client';

import { useState } from 'react';
import { useRouter } from 'next/navigation';

/** «Отметить возврат» у оплаченного заказа: деньги возвращаются в кабинете Prodamus, здесь снимаем дни доступа */
export default function RefundButton({ orderId, days }: { orderId: string; days: number }) {
  const router = useRouter();
  const [open, setOpen] = useState(false);
  const [removeDays, setRemoveDays] = useState(true);
  const [reason, setReason] = useState('');
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState('');

  async function submit() {
    setBusy(true);
    setError('');
    const res = await fetch(`/api/admin/orders/${orderId}/refund`, {
      method: 'POST',
      headers: { 'content-type': 'application/json' },
      body: JSON.stringify({ removeDays, reason }),
    }).catch(() => null);
    const d = await res?.json().catch(() => ({}));
    setBusy(false);
    if (!res?.ok) return setError(d?.error === 'bad_request' ? 'Неверный запрос' : (d?.message ?? d?.error ?? 'Не удалось сохранить'));
    setOpen(false);
    router.refresh();
  }

  if (!open) {
    return <button className="btn btn-ghost btn-sm mt-1" onClick={() => setOpen(true)} data-testid={`refund-open-${orderId}`}>Отметить возврат</button>;
  }
  return (
    <div className="mt-2 w-64 space-y-2 rounded-lg border border-slate-300 p-2 text-xs">
      <p className="text-slate-500">Сначала сделайте возврат в кабинете Prodamus («Заказы» → заказ → «Сделать возврат»), потом отметьте его здесь.</p>
      <label className="flex items-center gap-2">
        <input type="checkbox" checked={removeDays} onChange={(e) => setRemoveDays(e.target.checked)} />
        Снять дни доступа{days > 0 ? ` (${days >= 36500 ? 'навсегда' : days + ' дн.'})` : ''}
      </label>
      <input className="input w-full text-xs" placeholder="Причина (необязательно)" maxLength={300} value={reason} onChange={(e) => setReason(e.target.value)} />
      <div className="flex items-center gap-2">
        <button className="btn btn-primary btn-sm" disabled={busy} onClick={submit} data-testid={`refund-confirm-${orderId}`}>Подтвердить</button>
        <button className="btn btn-ghost btn-sm" disabled={busy} onClick={() => setOpen(false)}>Отмена</button>
        {error && <span className="text-red-600">{error}</span>}
      </div>
    </div>
  );
}
