import { adminRoute } from '@/lib/admin-api';
import { fail, json, readJson } from '@/lib/api';
import { getDb } from '@/lib/db';
import { getAnnouncement, sendAnnouncementBatch, sendAnnouncementToAdmin } from '@/lib/announcements';
import { writeAudit } from '@/lib/repo/admin-users';
import { TelegramError } from '@/lib/telegram';

export const dynamic = 'force-dynamic';
export const maxDuration = 60;

/** Тело: { key, mode: 'me' | 'all' }. 'me' — пробное сообщение себе; 'all' — очередная порция рассылки (до 100 человек). */
export const POST = (req: Request) =>
  adminRoute({}, async (admin) => {
    const b = await readJson(req);
    const a = typeof b?.key === 'string' ? getAnnouncement(b.key) : null;
    if (!a || (b?.mode !== 'me' && b?.mode !== 'all')) return fail(400, 'bad_request');

    if (b.mode === 'me') {
      try {
        await sendAnnouncementToAdmin(a, admin);
      } catch (e) {
        return fail(502, e instanceof TelegramError ? 'telegram_refused' : 'send_failed');
      }
      return json({ ok: true, mode: 'me' });
    }

    const r = await sendAnnouncementBatch(a);
    await writeAudit(await getDb(), admin, 'announce_send', null, { key: a.key, sent: r.sent, blocked: r.blocked, failed: r.failed });
    return json({ ok: true, mode: 'all', ...r });
  });
