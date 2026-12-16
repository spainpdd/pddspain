/** Заготовка сообщения человеку, который нажал «Оплатить», но не оплатил. Язык — по языку интерфейса в профиле. */
export function followUpMessage(displayName: string | null, lang: string | null | undefined): string {
  const name = (displayName ?? '').trim().split(/\s+/)[0] ?? '';
  if (lang === 'hy') {
    return `Բարև${name ? ', ' + name : ''}։ Գարն եմ pravaes.app-ից։ Տեսա, որ ցանկանում էիք բացել լիարժեք հասանելիությունը, բայց վճարումը չավարտվեց։ Ինչ-որ բան չստացվե՞ց։ Սիրով կօգնեմ։`;
  }
  if (lang === 'zh') {
    return `你好${name ? '，' + name : ''}！我是 pravaes.app 的 Gar。看到你想开通完整权限，但支付没有完成。是遇到什么问题了吗？我很乐意帮你。`;
  }
  return `Здравствуйте${name ? ', ' + name : ''}! Это Гар из приложения pravaes.app. Вижу, вы хотели открыть полный доступ, но оплата не завершилась. Что-то не получилось? Подскажу и помогу.`;
}

/** Ссылка, которая открывает Telegram с чатом и готовым текстом; без @username открыть чат нельзя — тогда null */
export function followUpLink(username: string | null | undefined, text: string): string | null {
  const u = (username ?? '').replace(/^@/, '').trim();
  if (!/^[A-Za-z0-9_]{4,32}$/.test(u)) return null;
  return `https://t.me/${u}?text=${encodeURIComponent(text)}`;
}
