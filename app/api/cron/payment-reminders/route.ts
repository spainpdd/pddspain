import { NextResponse } from 'next/server';
import { env } from '@/lib/env';
import { sendPaymentReminders } from '@/lib/bot';

export const dynamic = 'force-dynamic';
export const maxDuration = 60;

/**
 * Напоминания о неоплаченных заказах отдельно от «вопроса дня». Обычно их запускает ежедневный крон (/api/cron/daily);
 * этот адрес нужен, чтобы запускать чаще (например, раз в час на тарифе Vercel Pro или внешним планировщиком):
 * GET с заголовком Authorization: Bearer $CRON_SECRET. Повторные запуски безопасны — на заказ уходит одно напоминание.
 */
export async function GET(req: Request) {
  if (!env.cronSecret || req.headers.get('authorization') !== `Bearer ${env.cronSecret}`) {
    return NextResponse.json({ error: 'forbidden' }, { status: 403 });
  }
  if (!env.botToken) return NextResponse.json({ error: 'TELEGRAM_BOT_TOKEN не задан' }, { status: 503 });
  return NextResponse.json(await sendPaymentReminders());
}
