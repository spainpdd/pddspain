-- Разовые анонсы в Telegram: кому уже отправили (чтобы повторный запуск не слал дважды).
-- Применять ПОСЛЕ 023. Применить: Supabase → SQL Editor → вставить весь файл → Run (при вопросе про RLS — «Run without RLS»).
create table if not exists public.announcement_log (
  key      text        not null,
  user_id  uuid        not null references public.profiles(id) on delete cascade,
  sent_at  timestamptz not null default now(),
  primary key (key, user_id)
);
alter table public.announcement_log enable row level security;
