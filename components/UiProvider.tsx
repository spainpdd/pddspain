'use client';

import { createContext, useContext, useMemo } from 'react';
import { makeT, type UiLang, type UiT } from '@/lib/ui-i18n';

const Ctx = createContext<UiLang>('ru');

/** Задаёт язык интерфейса для клиентских компонентов приложения; в серверных используйте makeT(uiLangOf(user.trans_lang)) */
export function UiProvider({ lang, children }: { lang: UiLang; children: React.ReactNode }) {
  return <Ctx.Provider value={lang}>{children}</Ctx.Provider>;
}

export function useT(): UiT {
  const lang = useContext(Ctx);
  return useMemo(() => makeT(lang), [lang]);
}
