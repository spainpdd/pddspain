import { NextResponse } from 'next/server';
import { env } from '@/lib/env';
import { normalizeRefCode } from '@/lib/repo/referrals';

export const dynamic = 'force-dynamic';

/** Ссылка-приглашение https://pravaes.app/r/<код>: запоминаем код на 30 дней и ведём на главную */
export async function GET(_req: Request, { params }: { params: { code: string } }) {
  const res = NextResponse.redirect(new URL('/', env.siteUrl));
  const code = normalizeRefCode(params.code);
  if (code) res.cookies.set('ref', code, { path: '/', maxAge: 30 * 86_400, sameSite: 'lax', httpOnly: true, secure: env.siteUrl.startsWith('https://') });
  return res;
}
