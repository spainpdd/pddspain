'use client';

import { useState } from 'react';
import { useRouter } from 'next/navigation';

/** Две кнопки: «Отправить мне» (проба) и «Отправить всем» (с подтверждением, порциями по 100) */
export default function AnnounceButtons({ announcementKey, remaining }: { announcementKey: string; remaining: number }) {
  const router = useRouter();
  const [busy, setBusy] = useState(false);
  const [confirm, setConfirm] = useState(false);
  const [msg, setMsg] = useState<{ ok: boolean; text: string } | null>(null);

  async function call(mode: 'me' | 'all') {
    setBusy(true);
    setMsg(null);
    const res = await fetch('/api/admin/announce', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ key: announcementKey, mode }) }).catch(() => null);
    const d = await res?.json().catch(() => ({}));
    setBusy(false);
    setConfirm(false);
    if (!res?.ok) return setMsg({ ok: false, text: d?.error === 'telegram_refused' ? 'Telegram не принял сообщение: открой бота и нажми /start' : 'Не удалось отправить' });
    if (mode === 'me') setMsg({ ok: true, text: 'Отправлено тебе в Telegram — проверь, как выглядит.' });
    else {
      setMsg({ ok: true, text: `Отправлено: ${d.sent}. Заблокировали бота: ${d.blocked}. Ошибок: ${d.failed}. Осталось: ${d.remaining}.` });
      router.refresh();
    }
  }

  return (
    <div className="space-y-3">
      <div className="flex flex-wrap items-center gap-2">
        <button className="btn btn-ghost btn-sm" disabled={busy} onClick={() => call('me')} data-testid="announce-me">Отправить мне (проба)</button>
        {!confirm ? (
          <button className="btn btn-primary btn-sm" disabled={busy || remaining === 0} onClick={() => setConfirm(true)} data-testid="announce-all">
            {remaining === 0 ? 'Всем уже отправлено' : 'Отправить всем…'}
          </button>
        ) : (
          <>
            <span className="text-sm text-slate-600">Сообщение уйдёт до 100 людям из оставшихся {remaining}. Отменить нельзя.</span>
            <button className="btn btn-primary btn-sm" disabled={busy} onClick={() => call('all')} data-testid="announce-confirm">{busy ? 'Отправляем…' : 'Да, отправить'}</button>
            <button className="btn btn-ghost btn-sm" disabled={busy} onClick={() => setConfirm(false)}>Отмена</button>
          </>
        )}
      </div>
      {msg && <p className={`text-sm ${msg.ok ? 'text-green-700' : 'text-red-600'}`} role="status">{msg.text}</p>}
    </div>
  );
}
