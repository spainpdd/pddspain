-- Первый вход: человек выбирает язык экзамена, язык приложения/перевода и нужен ли перевод вопросов.
-- Применять ПОСЛЕ 021. Применить: Supabase → SQL Editor → вставить весь файл → Run.

-- null = ещё не проходил выбор языка (после входа его перекинет на экран «Добро пожаловать»)
alter table public.profiles add column if not exists onboarded_at timestamptz;
-- true = «учу без перевода»: кнопка перевода не показывается, в боте только оригинал
alter table public.profiles add column if not exists no_translation boolean not null default false;

-- Все, кто уже зарегистрирован, выбор не проходят: у них остаются нынешние настройки
update public.profiles set onboarded_at = coalesce(onboarded_at, now()) where onboarded_at is null;
