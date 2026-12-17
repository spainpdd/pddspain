import { ANNOUNCEMENTS, announcementStats } from '@/lib/announcements';
import AnnounceButtons from '@/components/admin/AnnounceButtons';

export const dynamic = 'force-dynamic';

const LANGS: { id: 'ru' | 'hy' | 'zh'; label: string }[] = [
  { id: 'ru', label: 'Русский' },
  { id: 'hy', label: 'Հայերեն' },
  { id: 'zh', label: '中文' },
];

/** Текст анонса для просмотра: убираем HTML-теги Telegram (<b>) */
const plain = (s: string) => s.replace(/<\/?b>/g, '');

export default async function AdminAnnounce() {
  const items = await Promise.all(ANNOUNCEMENTS.map(async (a) => ({ a, stats: await announcementStats(a.key) })));
  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-bold">Рассылка-анонсы</h1>
        <p className="mt-1 text-sm text-slate-500">
          Разовые сообщения в Telegram. Каждому человеку анонс уходит один раз, на языке его профиля, и только если у него включена рассылка (переключатель в Профиле, /stop в боте). Сначала отправь пробное себе, потом всем: рассылка идёт порциями по 100 человек.
        </p>
      </div>
      {items.map(({ a, stats }) => (
        <section key={a.key} className="card space-y-4 p-4" data-testid={`announce-${a.key}`}>
          <div className="flex flex-wrap items-baseline justify-between gap-2">
            <h2 className="font-semibold">{a.title}</h2>
            <span className="text-sm text-slate-500">получили: {stats.delivered} из {stats.total} · осталось: {stats.remaining}</span>
          </div>
          <div className="grid gap-3 md:grid-cols-3">
            {LANGS.map((l) => (
              <div key={l.id} className="rounded-xl border border-slate-200 p-3 text-sm">
                <div className="mb-1 text-xs font-semibold uppercase text-slate-400">{l.label} · кнопка «{a.button[l.id]}»</div>
                <p className="whitespace-pre-line">{plain(a.text[l.id])}</p>
              </div>
            ))}
          </div>
          <AnnounceButtons announcementKey={a.key} remaining={stats.remaining} />
        </section>
      ))}
    </div>
  );
}
