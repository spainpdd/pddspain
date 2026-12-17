import { redirect } from 'next/navigation';
import { requireUser } from '@/lib/auth';
import { countOpenErrors } from '@/lib/repo/users';
import BottomNav from '@/components/BottomNav';
import { UiProvider } from '@/components/UiProvider';
import { uiLangOf } from '@/lib/ui-i18n';

export const dynamic = 'force-dynamic';

export default async function AppLayout({ children }: { children: React.ReactNode }) {
  const user = await requireUser();
  if (!user.onboarded_at) redirect('/welcome');
  const errorsOpen = await countOpenErrors(user.id);
  return (
    <UiProvider lang={uiLangOf(user.trans_lang)}>
      <main className="mx-auto max-w-lg px-4 pb-24 pt-safe">{children}</main>
      <BottomNav errorsOpen={errorsOpen} />
    </UiProvider>
  );
}
