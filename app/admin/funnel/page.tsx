import Link from 'next/link';
import { FUNNEL_PERIODS, getFunnel, type FunnelSegment } from '@/lib/repo/funnel';
import { formatDateTime } from '@/lib/admin-format';
import { UserLink } from '@/components/admin/ui';
import { followUpLink, followUpMessage } from '@/lib/funnel-message';

export const dynamic = 'force-dynamic';

const periodLabel = (d: number) => (d === 0 ? 'За всё время' : `${d} дней`);

const COLS = ['Зарег.', 'Решали', '3 теста', 'Открыли оплату', 'Нажали «Оплатить»', 'Оплатили'];

function SegmentTable({ title, hint, rows }: { title: string; hint: string; rows: FunnelSegment[] }) {
  return (
    <section className="card overflow-hidden" data-testid={`segments-${title}`}>
      <div className="border-b border-slate-200 px-4 py-3">
        <h2 className="font-semibold">{title}</h2>
        <p className="text-xs text-slate-400">{hint}</p>
      </div>
      <div className="overflow-x-auto">
        <table className="w-full text-sm">
          <thead>
            <tr className="text-left text-xs text-slate-500">
              <th className="px-4 py-2 font-medium">Группа</th>
              {COLS.map((c) => <th key={c} className="px-2 py-2 text-right font-medium">{c}</th>)}
              <th className="px-4 py-2 text-right font-medium">Оплатили, %</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-slate-200/70">
            {rows.map((r) => {
              const reg = r.counts[0];
              const paid = r.counts[5];
              return (
                <tr key={r.key}>
                  <td className="px-4 py-2.5 font-medium">{r.label}</td>
                  {r.counts.map((n, i) => <td key={i} className="px-2 py-2.5 text-right tabular-nums">{n}</td>)}
                  <td className="px-4 py-2.5 text-right tabular-nums">{reg ? `${Math.round((paid / reg) * 1000) / 10}%` : '—'}</td>
                </tr>
              );
            })}
            {!rows.length && <tr><td colSpan={8} className="p-4 text-slate-500">Нет данных</td></tr>}
          </tbody>
        </table>
      </div>
    </section>
  );
}

export default async function AdminFunnel({ searchParams }: { searchParams: { days?: string } }) {
  const asked = Number(searchParams.days);
  const days = (FUNNEL_PERIODS as readonly number[]).includes(asked) ? asked : 30;
  const f = await getFunnel(days);
  const top = Math.max(1, f.steps[0].count);

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-bold">Воронка</h1>
        <p className="mt-1 text-sm text-slate-500">
          Берём тех, кто зарегистрировался за выбранный период (админы не считаются), и смотрим, как далеко они дошли. Видно, на каком шаге люди отваливаются.
        </p>
      </div>

      <div className="flex flex-wrap gap-2" role="tablist" aria-label="Период">
        {FUNNEL_PERIODS.map((d) => (
          <Link key={d} href={`/admin/funnel?days=${d}`} className={`btn btn-sm ${d === days ? 'btn-primary' : 'btn-ghost'}`} aria-current={d === days ? 'page' : undefined}>{periodLabel(d)}</Link>
        ))}
      </div>

      <ol className="space-y-3" data-testid="funnel-steps">
        {f.steps.map((s, i) => {
          const prev = i === 0 ? null : f.steps[i - 1].count;
          const fromPrev = prev ? Math.round((s.count / prev) * 100) : null;
          const fromTop = Math.round((s.count / top) * 100);
          return (
            <li key={s.key} className="card p-4" data-testid={`funnel-${s.key}`}>
              <div className="flex flex-wrap items-baseline justify-between gap-2">
                <div>
                  <div className="font-semibold">{i + 1}. {s.label}</div>
                  <div className="text-xs text-slate-400">{s.hint}</div>
                  {s.note && <div className="mt-0.5 text-xs text-slate-500" data-testid={`funnel-note-${s.key}`}>{s.note}</div>}
                </div>
                <div className="text-right">
                  <div className="text-2xl font-bold">{s.count}</div>
                  <div className="text-xs text-slate-500">
                    {i > 0 && fromPrev !== null ? `${fromPrev}% от прошлого шага · ` : ''}{fromTop}% от регистраций
                  </div>
                </div>
              </div>
              <div className="mt-3 h-2 overflow-hidden rounded-full bg-slate-100" aria-hidden>
                <div className="h-full rounded-full bg-brand-500" style={{ width: `${Math.max(s.count ? 2 : 0, fromTop)}%` }} />
              </div>
            </li>
          );
        })}
      </ol>

      <SegmentTable title="По языкам" hint="Язык приложения, который человек выбрал сам или получил по лендингу. Видно, где труднее платить или учиться." rows={f.byLang} />
      <SegmentTable title="По источнику" hint="Пришёл по ссылке друга или сам. В каждой строке числа — сколько человек дошло до шага (шаги идут слева направо)." rows={f.bySource} />

      <section className="card overflow-hidden">
        <div className="border-b border-slate-200 px-4 py-3">
          <h2 className="font-semibold">Нажали «Оплатить», но не оплатили</h2>
          <p className="text-xs text-slate-400">Кнопка «Написать» открывает Telegram с готовым сообщением (на языке человека) — ты отправляешь его сам. Последние 10.</p>
        </div>
        <ul className="divide-y divide-slate-200/70 text-sm">
          {f.abandoned.map((u) => {
            const link = followUpLink(u.telegram_username, followUpMessage(u.display_name, u.trans_lang));
            return (
              <li key={u.id} className="flex items-center justify-between gap-3 px-4 py-2.5">
                <UserLink id={u.id} name={u.display_name} username={u.telegram_username} />
                <div className="flex items-center gap-3">
                  <span className="text-xs text-slate-500">{formatDateTime(u.created_at)}</span>
                  {link ? (
                    <a href={link} target="_blank" rel="noreferrer" className="btn btn-primary btn-sm" data-testid="funnel-write">Написать</a>
                  ) : (
                    <span className="text-xs text-slate-400" title="У человека нет @username в Telegram — открыть чат по ссылке нельзя">нет @username</span>
                  )}
                </div>
              </li>
            );
          })}
          {!f.abandoned.length && <li className="p-4 text-slate-500">Таких нет</li>}
        </ul>
      </section>
    </div>
  );
}
