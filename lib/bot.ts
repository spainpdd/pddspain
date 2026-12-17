/**
 * Логика бота: команды, ответы на «вопрос дня», ежедневная рассылка.
 * Отправка сообщений внедряется через `tg`, чтобы тестировать без сети.
 */
import { env } from './env';
import { madridDateKey } from './engine';
import {
  answerKeyboard, callTelegram, explanationFor, esc, openAppKeyboard, questionText, TelegramError, type TgCall,
} from './telegram';
import { getQuestionOfDay, getQuestionsByIds } from './repo/content';
import { submitDaily, RuleError } from './repo/progress';
import { getProfileByTelegramId, getStats, listNotifiable, setInitialLang, setNotify, upsertTelegramUser } from './repo/users';
import { confirmLoginTicket, getTicketLang, getTicketRefCode } from './repo/login-tickets';
import { digestSummary, digestTitle, listDigestPages, listDigestRecipients, logDigest, sentPageIds } from './repo/digest';
import { choicesOf, type Choice, type Profile } from './types';
import { isChoice } from './engine';
import { isLifetimeAccess } from './plans';
import { claimReminder, listReminderCandidates, markHelpRequested, setReminderResult } from './repo/prodamus';
import { claimExpiryNotice, listExpiryCandidates, type ExpiryCandidate } from './repo/expiry';
import { attachReferral, normalizeRefCode, type ReferralReward } from './repo/referrals';

const HELP =
  'Команды:\n🎯 /question — вопрос дня\n📊 /stats — твои результаты\n🔕 /stop — отключить рассылку\n🔔 /start — включить рассылку';

/** Первое сообщение после /start: коротко, что внутри, и кнопка открытия приложения */
export function welcomeText(firstName: string): string {
  return [
    `Привет, ${esc(firstName)}! 👋`,
    '<b>DGT Права</b> — подготовка к теории DGT на русском.',
    [
      '✅ Разбор к каждому вопросу и перевод на русский или армянский',
      '🎯 Закрепление после каждых 10 тестов, чтобы пройденное не забывалось',
      '🔁 Ошибки возвращаются на повторение, пока вы их не исправите',
      '🚦 Каждый день здесь же — «вопрос дня»',
      '📚 Время от времени — полезные материалы: документы, запись на экзамен, права из других стран',
    ].join('\n'),
    'Нажмите кнопку ниже — откроется приложение с тестами.',
    HELP,
  ].join('\n\n');
}

async function sendQuestionOfDay(tg: TgCall, chatId: number, profile: Profile, prefix = '') {
  const q = await getQuestionOfDay(madridDateKey());
  if (!q) {
    await tg('sendMessage', { chat_id: chatId, text: 'Пока нет вопросов дня — загляни позже.' });
    return false;
  }
  await tg('sendMessage', {
    chat_id: chatId,
    parse_mode: 'HTML',
    text: prefix + questionText(q, profile.no_translation ? null : profile.trans_lang),
    reply_markup: answerKeyboard(q.id, choicesOf(q)),
  });
  return true;
}

export async function statsText(profile: Profile): Promise<string> {
  const s = await getStats(profile.id);
  const lines = [`📊 <b>Твои результаты</b>`];
  lines.push(
    s.today_answers
      ? `Сегодня: ${s.today_answers} ответов, верно ${s.today_correct} (${Math.round((s.today_correct / s.today_answers) * 100)}%)`
      : 'Сегодня ты ещё не решал(а) вопросы.',
  );
  lines.push(`Всего ответов: ${s.total_answers}, точность ${s.accuracy}%`);
  if (s.errors_open) lines.push(`В разделе «Ошибки»: ${s.errors_open}`);
  return lines.join('\n');
}

export async function handleUpdate(update: any, tg: TgCall = callTelegram): Promise<void> {
  if (update?.callback_query) return handleCallback(update.callback_query, tg);
  const m = update?.message;
  if (!m?.text || !m.from || m.chat?.type !== 'private') return;

  const chatId: number = m.chat.id;
  const text = String(m.text).trim();
  const cmd = text.split(/[\s@]/)[0].toLowerCase();

  if (cmd === '/start' || cmd === '/resume') {
    // контакт сохраняется сразу: человек мог ещё не входить на сайт
    const profile = await upsertTelegramUser({
      id: m.from.id, first_name: m.from.first_name, last_name: m.from.last_name, username: m.from.username,
    });
    await setNotify(profile.id, true);

    // Вход через бота напрямую (кнопка «Войти через Telegram» на сайте): /start login_<token>
    const payload = text.slice(cmd.length).trim();
    // Приглашение: https://t.me/<бот>?start=ref_<код> (привязка работает только для нового человека, ещё ничего не купившего)
    if (payload.startsWith('ref_')) await attachReferral(profile.id, normalizeRefCode(payload.slice(4))).catch(() => false);
    if (payload.startsWith('login_')) {
      const ticketToken = payload.slice('login_'.length);
      const confirmed = await confirmLoginTicket(ticketToken, m.from.id);
      if (confirmed) {
        // человек пришёл на сайт по приглашению: код лежал в тикете
        const refCode = await getTicketRefCode(ticketToken).catch(() => null);
        if (refCode) await attachReferral(profile.id, refCode).catch(() => false);
        await setInitialLang(profile.id, await getTicketLang(ticketToken).catch(() => null)).catch(() => {});
        await tg('sendMessage', {
          chat_id: chatId,
          parse_mode: 'HTML',
          text: `✅ Вход подтверждён, ${esc(m.from.first_name || '')}! Вернитесь на сайт — вы уже авторизованы. Или нажмите кнопку ниже, чтобы открыть приложение здесь.\n\n${HELP}`,
          // ссылка входит в аккаунт в том браузере, где её откроют (встроенный браузер Telegram, браузер на ПК)
          reply_markup: openAppKeyboard(`/api/auth/telegram/ticket/${ticketToken}/enter`),
        });
        return;
      }
      // тикет не найден/истёк/уже использован — не молчим, просто идём дальше обычным приветствием
    }

    await tg('sendMessage', {
      chat_id: chatId,
      parse_mode: 'HTML',
      text: welcomeText(m.from.first_name || ''),
      reply_markup: openAppKeyboard('/dashboard'),
    });
    return;
  }

  const profile = await getProfileByTelegramId(m.from.id);
  if (!profile) {
    await tg('sendMessage', { chat_id: chatId, text: 'Нажми /start, чтобы начать.' });
    return;
  }

  switch (cmd) {
    case '/question':
      await sendQuestionOfDay(tg, chatId, profile);
      break;
    case '/stats':
      await tg('sendMessage', { chat_id: chatId, parse_mode: 'HTML', text: await statsText(profile), reply_markup: openAppKeyboard('/dashboard') });
      break;
    case '/stop':
      await setNotify(profile.id, false);
      await tg('sendMessage', { chat_id: chatId, text: 'Рассылка отключена. Включить снова: /start' });
      break;
    default:
      await tg('sendMessage', { chat_id: chatId, text: HELP });
  }
}

async function handleCallback(cb: any, tg: TgCall) {
  const data = String(cb.data ?? '');
  const help = /^h:(\d{1,18})$/.exec(data);
  if (help) return handlePayHelp(cb, help[1], tg);
  const match = /^d:([0-9a-f-]{36}):([abc])$/i.exec(data);
  const chatId = cb.message?.chat?.id;
  if (!match || !chatId) {
    await tg('answerCallbackQuery', { callback_query_id: cb.id }).catch(() => {});
    return;
  }
  const profile = await getProfileByTelegramId(cb.from.id);
  if (!profile) {
    await tg('answerCallbackQuery', { callback_query_id: cb.id, text: 'Сначала нажми /start' });
    return;
  }
  const choice = match[2].toLowerCase();
  if (!isChoice(choice)) return;

  try {
    const r = await submitDaily(profile.id, match[1], choice as Choice);
    await tg('answerCallbackQuery', { callback_query_id: cb.id, text: r.correct ? 'Верно! ✅' : 'Неверно ❌' });
    // убираем кнопки, чтобы не отвечали дважды
    await tg('editMessageReplyMarkup', {
      chat_id: chatId, message_id: cb.message.message_id, reply_markup: { inline_keyboard: [] },
    }).catch(() => {});
    const exp = explanationFor(r.question, profile.no_translation ? null : profile.trans_lang);
    const head = r.correct
      ? '✅ <b>Верно!</b>'
      : `❌ <b>Неверно.</b> Правильный ответ: <b>${r.question.correct.toUpperCase()}</b>\nВопрос сохранён в раздел «Ошибки».`;
    await tg('sendMessage', {
      chat_id: chatId,
      parse_mode: 'HTML',
      text: exp ? `${head}\n\n💡 ${esc(exp)}` : head,
      reply_markup: openAppKeyboard('/errors'),
    });
  } catch (e) {
    if (e instanceof RuleError) {
      await tg('answerCallbackQuery', { callback_query_id: cb.id, text: 'Этот вопрос уже недоступен' }).catch(() => {});
      return;
    }
    throw e;
  }
}

/** Ежедневная рассылка. Возвращает счётчики. */
export async function sendDailyBroadcast(tg: TgCall = callTelegram, delayMs = 40) {
  const users = await listNotifiable();
  const res = { total: users.length, sent: 0, blocked: 0, failed: 0, skipped: 0 };
  const q = await getQuestionOfDay(madridDateKey());
  if (!q) return { ...res, skipped: users.length };

  for (const u of users) {
    try {
      const s = await getStats(u.id);
      const recap = s.total_answers
        ? `Вчера и раньше ты уже решил(а) ${s.total_answers} вопросов, точность ${s.accuracy}%.${s.errors_open ? ` В «Ошибках» ждут ${s.errors_open}.` : ''}\n\n`
        : '';
      await tg('sendMessage', {
        chat_id: u.telegram_id,
        parse_mode: 'HTML',
        text: recap + questionText(q, u.no_translation ? null : u.trans_lang),
        reply_markup: answerKeyboard(q.id, choicesOf(q)),
      });
      res.sent++;
    } catch (e) {
      if (e instanceof TelegramError && e.blocked) {
        await setNotify(u.id, false); // пользователь заблокировал бота — больше не пишем
        res.blocked++;
      } else res.failed++;
    }
    if (delayMs) await new Promise((r) => setTimeout(r, delayMs));
  }
  return res;
}

/** Текст рассылки «Полезно»: заголовок и краткое описание материала + приглашение прочитать в приложении */
export function usefulDigestText(p: { icon: string | null; title: string; summary: string }): string {
  return [
    '📚 <b>Из раздела «Полезно»</b>',
    `${p.icon ? esc(p.icon) + ' ' : ''}<b>${esc(p.title)}</b>${p.summary ? `\n\n${esc(p.summary)}` : ''}`,
    '<i>Откройте материал в приложении — там всё подробно, с шагами и ссылками.</i>',
  ].join('\n\n');
}

/**
 * Рассылка материалов из «Полезно»: каждому, кто не заходил 2+ дня, — первый ещё не присланный ему материал.
 * Запускается по расписанию 2 раза в неделю (vercel.json). Отключается /stop или переключателем в профиле.
 */
export async function sendUsefulDigest(tg: TgCall = callTelegram, delayMs = 40) {
  const pages = await listDigestPages();
  const users = pages.length ? await listDigestRecipients() : [];
  const res = { candidates: users.length, sent: 0, blocked: 0, failed: 0, nothing_new: 0 };
  for (const u of users) {
    const seen = await sentPageIds(u.id);
    const page = pages.find((p) => !seen.has(p.id));
    if (!page) {
      res.nothing_new++;
      continue;
    }
    const lang = u.trans_lang === 'hy' ? 'hy' : 'ru';
    try {
      await tg('sendMessage', {
        chat_id: u.telegram_id,
        parse_mode: 'HTML',
        text: usefulDigestText({ icon: page.icon, title: digestTitle(page, lang), summary: digestSummary(page, lang) }),
        reply_markup: openAppKeyboard(`/useful/${page.slug}`, 'Читать в приложении'),
      });
      await logDigest(u.id, page.id);
      res.sent++;
    } catch (e) {
      if (e instanceof TelegramError && e.blocked) {
        await setNotify(u.id, false);
        res.blocked++;
      } else res.failed++;
    }
    if (delayMs) await new Promise((r) => setTimeout(r, delayMs));
  }
  return res;
}

/** Уведомление о покупке (если у пользователя есть чат с ботом — иначе тихо игнорируем) */
export async function notifyPaid(telegramId: number, until: string, tg: TgCall = callTelegram) {
  if (!env.botToken) return;
  await tg('sendMessage', {
    chat_id: telegramId,
    parse_mode: 'HTML',
    text: isLifetimeAccess(until)
      ? '✅ Оплата получена. Доступ открыт <b>навсегда</b>. Удачи на экзамене!'
      : `✅ Оплата получена. Доступ открыт до <b>${new Date(until).toLocaleDateString('ru-RU')}</b>. Удачи на экзамене!`,
    reply_markup: openAppKeyboard('/test'),
  }).catch(() => {});
}

export interface AdminPaidInfo {
  orderNum: string;
  planTitle: string;
  rub: number;
  shown: string | null;
  isTest: boolean;
  userName: string;
  username: string | null;
  telegramId: number;
  until: string;
}

/** Сообщение администраторам (ADMIN_TELEGRAM_IDS) о новой оплате. Ошибки отправки не пробрасываем: платёж уже принят. */
export async function notifyAdminPaid(info: AdminPaidInfo, tg: TgCall = callTelegram) {
  if (!env.botToken) return;
  const ids = env.adminTelegramIds;
  if (ids.length === 0) return;
  const who = `${esc(info.userName)}${info.username ? ` (@${esc(info.username)})` : ''}, id ${info.telegramId}`;
  const lines = [
    `${info.isTest ? '🧪 Тестовая оплата' : '💰 Новая оплата'}: <b>${esc(info.planTitle)}</b>`,
    `Сумма: <b>${info.rub.toLocaleString('ru-RU')} ₽</b>${info.shown ? ` (на сайте: ${esc(info.shown)})` : ''}`,
    `Пользователь: ${who}`,
    `Доступ до: ${isLifetimeAccess(info.until) ? 'навсегда' : new Date(info.until).toLocaleDateString('ru-RU')}`,
    `Заказ № ${esc(info.orderNum)}`,
  ];
  await Promise.all(
    ids.map((id) => tg('sendMessage', { chat_id: id, parse_mode: 'HTML', text: lines.join('\n') }).catch(() => {})),
  );
}

/** Уведомление о подарочном доступе от администратора */
export async function notifyGift(telegramId: number, until: string, tg: TgCall = callTelegram): Promise<boolean> {
  if (!env.botToken) return false;
  try {
    await tg('sendMessage', {
      chat_id: telegramId,
      parse_mode: 'HTML',
      text: `🎁 Вам открыт доступ ко всем тестам до <b>${new Date(until).toLocaleDateString('ru-RU')}</b>. Удачи на экзамене!`,
      reply_markup: openAppKeyboard('/test'),
    });
    return true;
  } catch {
    return false;
  }
}

/* ───────── напоминания об окончании доступа и награда за приглашение ───────── */

type MsgLang = 'ru' | 'hy' | 'zh';
const msgLang = (l: string | null | undefined): MsgLang => (l === 'hy' ? 'hy' : l === 'zh' ? 'zh' : 'ru');
const fmtDate = (iso: string) => new Date(iso).toLocaleDateString('ru-RU', { timeZone: 'Europe/Madrid' });

const EXPIRY_TEXT: Record<'soon' | 'ended', Record<MsgLang, (name: string, date: string) => string>> = {
  soon: {
    ru: (n, d) => `${n ? esc(n) + ', ваш' : 'Ваш'} доступ в «DGT Права» заканчивается <b>${d}</b>. Продлите, чтобы подготовка к экзамену не прерывалась: прогресс и ошибки сохранятся.`,
    hy: (n, d) => `${n ? esc(n) + ', Ձեր' : 'Ձեր'} հասանելիությունը «DGT Права»-ում ավարտվում է <b>${d}</b>։ Երկարացրեք, որպեսզի քննությանը նախապատրաստումը չընդհատվի. առաջընթացը և սխալները կպահպանվեն։`,
    zh: (n, d) => `${n ? esc(n) + '，您' : '您'}在「DGT Права」的访问权限将于 <b>${d}</b> 到期。续费即可不间断地备考，学习进度和错题都会保留。`,
  },
  ended: {
    ru: (n, d) => `${n ? esc(n) + ', ваш' : 'Ваш'} доступ в «DGT Права» закончился ${d}. Прогресс и ошибки на месте: продлите доступ и продолжайте с того же места.`,
    hy: (n, d) => `${n ? esc(n) + ', Ձեր' : 'Ձեր'} հասանելիությունը «DGT Права»-ում ավարտվել է ${d}։ Առաջընթացը և սխալները պահպանված են. երկարացրեք հասանելիությունը և շարունակեք նույն տեղից։`,
    zh: (n, d) => `${n ? esc(n) + '，您' : '您'}在「DGT Права」的访问权限已于 ${d} 到期。学习进度和错题仍然保留，续费后可从上次的位置继续。`,
  },
};
const EXPIRY_BUTTON: Record<MsgLang, string> = { ru: 'Продлить доступ', hy: 'Երկարացնել հասանելիությունը', zh: '续费' };

export function expiryReminderMessage(c: Pick<ExpiryCandidate, 'kind' | 'trans_lang' | 'display_name' | 'access_until'>) {
  const l = msgLang(c.trans_lang);
  const text = EXPIRY_TEXT[c.kind][l]((c.display_name ?? '').trim(), fmtDate(c.access_until));
  // кнопка со ссылкой — только на https (иначе Telegram отклонит всё сообщение)
  const reply_markup = env.siteUrl.startsWith('https://') ? { inline_keyboard: [[{ text: EXPIRY_BUTTON[l], url: env.siteUrl + '/pay' }]] } : undefined;
  return { text, reply_markup };
}

/**
 * Напоминания об окончании доступа: за 3 дня и через день после. Для каждой даты окончания — по одному сообщению каждого вида.
 * Запускается из ежедневного крона (/api/cron/daily).
 */
export async function sendExpiryReminders(tg: TgCall = callTelegram, delayMs = 40) {
  const list = await listExpiryCandidates();
  const res = { candidates: list.length, sent: 0, blocked: 0, failed: 0, skipped: 0 };
  for (const c of list) {
    if (!(await claimExpiryNotice(c))) {
      res.skipped++;
      continue;
    }
    try {
      const m = expiryReminderMessage(c);
      await tg('sendMessage', { chat_id: c.telegram_id, parse_mode: 'HTML', text: m.text, ...(m.reply_markup ? { reply_markup: m.reply_markup } : {}) });
      res.sent++;
    } catch (e) {
      if (e instanceof TelegramError && e.blocked) res.blocked++;
      else res.failed++;
    }
    if (delayMs) await new Promise((r) => setTimeout(r, delayMs));
  }
  return res;
}

const REWARD_TEXT: Record<MsgLang, (days: number, until: string | null) => string> = {
  ru: (d, u) => `🎉 Ваш друг оформил подписку по вашему приглашению. ${d > 0 ? `Вам добавлено <b>+${d} дн.</b>${u ? ` Доступ до <b>${fmtDate(u)}</b>.` : ''}` : 'У вас уже безлимитный доступ, спасибо, что делитесь приложением!'}`,
  hy: (d, u) => `🎉 Ձեր ընկերը Ձեր հրավերով բաժանորդագրություն է ձեռք բերել։ ${d > 0 ? `Ձեզ ավելացվել է <b>+${d} օր</b>։${u ? ` Հասանելիությունը մինչև <b>${fmtDate(u)}</b>։` : ''}` : 'Դուք արդեն ունեք անսահմանափակ հասանելիություն, շնորհակալություն հավելվածը կիսելու համար։'}`,
  zh: (d, u) => `🎉 您邀请的朋友已购买订阅。${d > 0 ? `已为您增加 <b>${d} 天</b>。${u ? `访问权限有效期至 <b>${fmtDate(u)}</b>。` : ''}` : '您已拥有永久访问权限，感谢您的分享！'}`,
};

/** Пригласившему: друг купил подписку, вам начислены дни */
export async function notifyReferralReward(r: ReferralReward, tg: TgCall = callTelegram) {
  if (!env.botToken) return;
  await tg('sendMessage', {
    chat_id: r.referrerTelegramId,
    parse_mode: 'HTML',
    text: REWARD_TEXT[msgLang(r.referrerLang)](r.days, r.until),
    reply_markup: openAppKeyboard('/profile'),
  }).catch(() => {});
}

/* ───────── напоминание о неоплаченном заказе ───────── */

type ReminderLang = 'ru' | 'hy';

const REMINDER_TEXT: Record<ReminderLang, (name: string) => string> = {
  ru: (name) =>
    [
      `Здравствуйте${name ? ', ' + esc(name) : ''}! 👋`,
      'Вы начали оформлять доступ в «DGT Права», но оплата не завершилась. Так бывает: карта не прошла, банк запросил подтверждение или страница оплаты показалась непонятной.',
      '<b>Нужна ли помощь с оплатой?</b> Нажмите «Нужна помощь» — мы сами напишем вам в Telegram и всё подскажем. Если помощь не нужна, можно просто вернуться к оплате.',
    ].join('\n\n'),
  hy: (name) =>
    [
      `Բարև Ձեզ${name ? ', ' + esc(name) : ''}։ 👋`,
      'Դուք սկսել եք «DGT Права»-ի հասանելիության ձևակերպումը, սակայն վճարումը չի ավարտվել։ Դա պատահում է. քարտը չի անցել, բանկը հաստատում է պահանջել, կամ վճարման էջը անհասկանալի է թվացել։',
      '<b>Օգնության կարիք ունե՞ք վճարման հարցում։</b> Սեղմեք «Օգնություն է պետք»՝ մենք ինքներս կգրենք Ձեզ Telegram-ում։ Եթե օգնություն պետք չէ, կարող եք պարզապես վերադառնալ վճարմանը։',
    ].join('\n\n'),
};

const REMINDER_BUTTONS: Record<ReminderLang, { pay: string; help: string }> = {
  ru: { pay: 'Вернуться к оплате', help: 'Нужна помощь' },
  hy: { pay: 'Վերադառնալ վճարմանը', help: 'Օգնություն է պետք' },
};

/** Сообщение-напоминание и кнопки. Кнопка оплаты — только если сайт на https (иначе Telegram отклонит всё сообщение) */
export function paymentReminderMessage(lang: string, orderId: string, name: string | null) {
  const l: ReminderLang = lang === 'hy' ? 'hy' : 'ru';
  const b = REMINDER_BUTTONS[l];
  const row: { text: string; url?: string; callback_data?: string }[] = [];
  if (env.siteUrl.startsWith('https://')) row.push({ text: b.pay, url: env.siteUrl + '/pay' });
  row.push({ text: b.help, callback_data: `h:${orderId}` });
  return { text: REMINDER_TEXT[l]((name ?? '').trim()), reply_markup: { inline_keyboard: [row] } };
}

/**
 * Напоминания о неоплаченных заказах: каждому подходящему человеку — одно сообщение (условия — в listReminderCandidates).
 * Запускается из ежедневного крона (/api/cron/daily) и отдельно по /api/cron/payment-reminders.
 */
export async function sendPaymentReminders(tg: TgCall = callTelegram, delayMs = 40) {
  const list = await listReminderCandidates();
  const res = { candidates: list.length, sent: 0, blocked: 0, failed: 0, skipped: 0 };
  for (const c of list) {
    if (!(await claimReminder(c.order_id))) {
      res.skipped++;
      continue;
    }
    try {
      const m = paymentReminderMessage(c.trans_lang, c.order_id, c.display_name);
      await tg('sendMessage', { chat_id: c.telegram_id, parse_mode: 'HTML', text: m.text, reply_markup: m.reply_markup });
      await setReminderResult(c.order_id, 'sent');
      res.sent++;
    } catch (e) {
      if (e instanceof TelegramError && e.blocked) {
        await setReminderResult(c.order_id, 'blocked');
        res.blocked++;
      } else {
        await setReminderResult(c.order_id, 'failed');
        res.failed++;
      }
    }
    if (delayMs) await new Promise((r) => setTimeout(r, delayMs));
  }
  return res;
}

/** «Нужна помощь» в напоминании: подтверждаем человеку и сразу пишем администраторам, кому и о каком заказе */
async function handlePayHelp(cb: any, orderId: string, tg: TgCall) {
  const chatId = cb.message?.chat?.id;
  const profile = await getProfileByTelegramId(cb.from.id);
  const order = profile ? await markHelpRequested(orderId, profile.id) : null;
  if (!profile || !order || !chatId) {
    await tg('answerCallbackQuery', { callback_query_id: cb.id }).catch(() => {});
    return;
  }
  const hy = profile.trans_lang === 'hy';
  await tg('answerCallbackQuery', { callback_query_id: cb.id, text: hy ? 'Շնորհակալություն, շուտով կգրենք' : 'Спасибо! Скоро напишем' }).catch(() => {});
  await tg('editMessageReplyMarkup', { chat_id: chatId, message_id: cb.message.message_id, reply_markup: { inline_keyboard: [] } }).catch(() => {});
  await tg('sendMessage', {
    chat_id: chatId,
    text: hy ? 'Շնորհակալություն։ Մենք շուտով կգրենք Ձեզ այստեղ՝ Telegram-ում։' : 'Спасибо! Мы получили запрос и скоро напишем вам здесь, в Telegram.',
  }).catch(() => {});
  const who = [esc(profile.display_name || 'без имени'), profile.telegram_username ? `@${esc(profile.telegram_username)}` : null, `id ${profile.telegram_id}`].filter(Boolean).join(' · ');
  const text = [
    '🆘 <b>Просят помощь с оплатой</b>',
    `${who}\n<a href="tg://user?id=${profile.telegram_id}">Написать в Telegram</a>`,
    `Заказ №${order.order_id}, тариф ${esc(order.plan)}, ${Math.round(order.sum_kopecks / 100).toLocaleString('ru-RU')} ₽, создан ${new Date(order.created_at).toLocaleString('ru-RU', { timeZone: 'Europe/Madrid' })}`,
  ].join('\n\n');
  for (const adminId of env.adminTelegramIds) {
    await tg('sendMessage', { chat_id: adminId, parse_mode: 'HTML', text }).catch(() => {});
  }
}
