import { NextResponse } from 'next/server';
import { env } from '@/lib/env';
import { sendDailyBroadcast, sendExpiryReminders, sendPaymentReminders } from '@/lib/bot';

export const dynamic = 'force-dynamic';
export const maxDuration = 60;

/** Ежедневная рассылка «вопрос дня». Vercel Cron шлёт заголовок Authorization: Bearer $CRON_SECRET */
export async function GET(req: Request) {
  if (!env.cronSecret || req.headers.get('authorization') !== `Bearer ${env.cronSecret}`) {
    return NextResponse.json({ error: 'forbidden' }, { status: 403 });
  }
  if (!env.botToken) return NextResponse.json({ error: 'TELEGRAM_BOT_TOKEN не задан' }, { status: 503 });
  // Сначала напоминания об оплате (их мало и они важнее), сбой в них не должен ломать «вопрос дня»
  let reminders: unknown = null;
  try {
    reminders = await sendPaymentReminders();
  } catch (e) {
    console.error('payment reminders failed', e);
    reminders = { error: 'failed' };
  }
  let expiry: unknown = null;
  try {
    expiry = await sendExpiryReminders();
  } catch (e) {
    console.error('expiry reminders failed', e);
    expiry = { error: 'failed' };
  }
  return NextResponse.json({ ...(await sendDailyBroadcast()), payment_reminders: reminders, expiry_reminders: expiry });
}
