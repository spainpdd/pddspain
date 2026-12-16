import { NextResponse } from 'next/server';
import { cookies } from 'next/headers';
import { env } from '@/lib/env';
import { createLoginTicket } from '@/lib/repo/login-tickets';
import { normalizeRefCode } from '@/lib/repo/referrals';
import { getSiteLang } from '@/lib/site-lang';

export const dynamic = 'force-dynamic';

/** Создаёт тикет для входа через бота напрямую. Клиент переходит на botUrl и поллит GET .../ticket/[token]. */
export async function POST() {
  if (!env.botUsername) return NextResponse.json({ error: 'bot not configured' }, { status: 500 });
  // приглашение (cookie ref ставит /r/<код>) и язык лендинга переезжают вместе с тикетом в бота
  const ref = normalizeRefCode(cookies().get('ref')?.value);
  const lang = getSiteLang();
  const token = await createLoginTicket(ref, lang);
  return NextResponse.json({ token, botUrl: `https://t.me/${env.botUsername}?start=login_${token}` });
}
