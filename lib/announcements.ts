import 'server-only';
import { getDb } from './db';
import { callTelegram, openAppKeyboard, TelegramError, type TgCall } from './telegram';
import { setNotify } from './repo/users';
import type { Profile } from './types';

type L = 'ru' | 'hy' | 'zh';
const lang = (l: string | null | undefined): L => (l === 'hy' ? 'hy' : l === 'zh' ? 'zh' : 'ru');

export interface Announcement {
  key: string;
  title: string;
  text: Record<L, string>;
  button: Record<L, string>;
  /** куда ведёт кнопка в приложении */
  path: string;
}

/**
 * Разовые анонсы. Каждый уходит человеку один раз (таблица announcement_log), на языке его профиля,
 * и только тем, у кого не выключена рассылка (переключатель в Профиле или /stop в боте).
 */
export const ANNOUNCEMENTS: Announcement[] = [
  {
    key: 'referral-zh-2026-12',
    title: 'Приглашение друзей + китайский язык',
    path: '/profile',
    button: { ru: 'Пригласить друга', hy: 'Հրավիրել ընկերոջը', zh: '邀请好友' },
    text: {
      ru: [
        '🎁 <b>Новое в «DGT Права»</b>',
        '👥 <b>Пригласите друга — получите +30 дней доступа.</b> Как только друг купит любую подписку, дни добавятся вам. Личная ссылка — в Профиле, карточка «Пригласить друга».',
        '🇨🇳 Приложение теперь и на китайском: интерфейс и перевод вопросов на 中文. Если у вас есть китайскоязычные друзья, которые сдают на права в Испании, перешлите им.',
        '🌐 Всё приложение теперь можно включить и на армянском. Язык меняется в Профиле.',
      ].join('\n\n'),
      hy: [
        '🎁 <b>Նորություն «DGT Права»-ում</b>',
        '👥 <b>Հրավիրեք ընկերոջը և ստացեք +30 օր հասանելիություն։</b> Հենց ընկերը գնի որևէ բաժանորդագրություն, օրերը կավելացվեն ձեզ։ Անձնական հղումը՝ Պրոֆիլում, «Հրավիրել ընկերոջը» բաժնում։',
        '🇨🇳 Հավելվածն այժմ նաև չինարենով է՝ ինտերֆեյսը և հարցերի թարգմանությունը 中文-ով։ Եթե ունեք չինալեզու ընկերներ, ովքեր Իսպանիայում վարորդական իրավունք են ստանում, փոխանցեք նրանց։',
        '🌐 Հավելվածի ողջ ինտերֆեյսն այժմ հասանելի է նաև հայերենով։ Լեզուն փոխվում է Պրոֆիլում։',
      ].join('\n\n'),
      zh: [
        '🎁 <b>「DGT Права」新功能</b>',
        '👥 <b>邀请好友，获得 +30 天权限。</b>好友购买任意订阅后，天数将自动加到你的账户。专属链接在「我的」→「邀请好友」。',
        '🇨🇳 应用现已支持中文：界面和题目翻译均为中文。如果你有在西班牙考驾照的中文朋友，欢迎转发给他们。',
        '🌐 语言可随时在「我的」页面切换。',
      ].join('\n\n'),
    },
  },
];

export const getAnnouncement = (key: string) => ANNOUNCEMENTS.find((a) => a.key === key) ?? null;

export function announcementMessage(a: Announcement, userLang: string | null | undefined) {
  const l = lang(userLang);
  return { text: a.text[l], reply_markup: openAppKeyboard(a.path, a.button[l]) };
}

/** Сколько человек получит анонс: всего с включённой рассылкой, уже получили (delivered), осталось */
export async function announcementStats(key: string) {
  const db = await getDb();
  const r = (
    await db.query<{ total: number; delivered: number }>(
      `select count(*)::int as total,
              count(*) filter (where exists (select 1 from announcement_log l where l.key = $1 and l.user_id = p.id))::int as delivered
         from profiles p where p.notify and p.blocked_at is null`,
      [key],
    )
  )[0];
  return { total: r.total, delivered: r.delivered, remaining: r.total - r.delivered };
}

/** Пробное сообщение самому администратору (в журнал не пишется) */
export async function sendAnnouncementToAdmin(a: Announcement, admin: Profile, tg: TgCall = callTelegram) {
  const m = announcementMessage(a, admin.trans_lang);
  await tg('sendMessage', { chat_id: admin.telegram_id, parse_mode: 'HTML', ...m });
}

/**
 * Рассылка порцией: не больше `limit` человек за вызов (чтобы уложиться в лимит времени функции),
 * остальным — следующим нажатием. Каждому уходит один раз.
 */
export async function sendAnnouncementBatch(a: Announcement, opts: { limit?: number; delayMs?: number; tg?: TgCall } = {}) {
  const tg = opts.tg ?? callTelegram;
  const limit = opts.limit ?? 100;
  const delayMs = opts.delayMs ?? 40;
  const db = await getDb();
  const users = await db.query<{ id: string; telegram_id: number; trans_lang: string }>(
    `select p.id, p.telegram_id, p.trans_lang from profiles p
      where p.notify and p.blocked_at is null
        and not exists (select 1 from announcement_log l where l.key = $1 and l.user_id = p.id)
      order by p.created_at limit $2`,
    [a.key, limit],
  );
  const res = { picked: users.length, sent: 0, blocked: 0, failed: 0 };
  for (const u of users) {
    // сначала «занимаем» место в журнале: второй одновременный запуск этому человеку уже не отправит
    const claimed = await db.query(`insert into announcement_log (key, user_id) values ($1, $2) on conflict do nothing returning user_id`, [a.key, u.id]);
    if (!claimed.length) continue;
    try {
      await tg('sendMessage', { chat_id: u.telegram_id, parse_mode: 'HTML', ...announcementMessage(a, u.trans_lang) });
      res.sent++;
    } catch (e) {
      if (e instanceof TelegramError && e.blocked) {
        await setNotify(u.id, false); // заблокировал бота — больше не пишем
        res.blocked++;
      } else {
        await db.query(`delete from announcement_log where key = $1 and user_id = $2`, [a.key, u.id]); // сбой: можно повторить следующей порцией
        res.failed++;
      }
    }
    if (delayMs) await new Promise((r) => setTimeout(r, delayMs));
  }
  return { ...res, ...(await announcementStats(a.key)) };
}
