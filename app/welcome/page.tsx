import { redirect } from 'next/navigation';
import { requireUser } from '@/lib/auth';
import { uiLangOf } from '@/lib/ui-i18n';
import WelcomeForm from '@/components/WelcomeForm';

export const dynamic = 'force-dynamic';
export const metadata = { title: 'DGT' };

/** Первый вход: выбор языка. Тот, кто уже выбрал (или зарегистрирован раньше), сразу уходит на главную. */
export default async function WelcomePage() {
  const user = await requireUser();
  if (user.onboarded_at) redirect('/dashboard');
  return (
    <main className="mx-auto max-w-lg px-4 pb-10 pt-safe">
      <div className="pt-8">
        <WelcomeForm initialLang={uiLangOf(user.trans_lang)} />
      </div>
    </main>
  );
}
