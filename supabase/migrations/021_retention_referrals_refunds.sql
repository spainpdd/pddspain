-- ============================================================
-- 1) Напоминания об окончании доступа (Telegram)
-- 2) Реферальная программа: +30 дней пригласившему, когда приглашённый впервые что-то купил
-- 3) Отметка возврата по заказу Prodamus (админка → Платежи)
-- Применять ПОСЛЕ 020. Идемпотентно (можно запускать повторно).
-- Применить: Supabase → SQL Editor → вставить весь файл → Run  (либо: npm run db:migrate)
-- ============================================================

-- 1) Напоминания: храним, для какой даты окончания доступа уже отправили сообщение.
--    Человек продлил доступ → дата другая → следующий срок получит свои напоминания.
alter table public.profiles add column if not exists expiry_warned_for  timestamptz;  -- «заканчивается через 3 дня»
alter table public.profiles add column if not exists expired_notice_for timestamptz;  -- «доступ закончился»

-- 2) Рефералка
alter table public.profiles add column if not exists referral_code text;
alter table public.profiles add column if not exists referred_by   uuid references public.profiles(id) on delete set null;
create unique index if not exists profiles_referral_code_key on public.profiles (referral_code) where referral_code is not null;
create index if not exists profiles_referred_by_idx on public.profiles (referred_by) where referred_by is not null;

-- Одна награда на одного приглашённого (referee_id unique) — повторные уведомления об оплате вторую не дадут
create table if not exists public.referral_rewards (
  id          bigserial primary key,
  referrer_id uuid not null references public.profiles(id) on delete cascade,
  referee_id  uuid not null unique references public.profiles(id) on delete cascade,
  order_id    text,
  days        int  not null,
  created_at  timestamptz not null default now()
);
create index if not exists referral_rewards_referrer_idx on public.referral_rewards (referrer_id);
alter table public.referral_rewards enable row level security;

-- Реферальный код, с которым человек пришёл на сайт, переживает переход в Telegram и обратно
alter table public.login_tickets add column if not exists ref_code text;
-- Язык, на котором человек смотрел лендинг: новый аккаунт получает его как язык интерфейса и перевода
alter table public.login_tickets add column if not exists lang text;

-- 3) Возвраты
alter table public.prodamus_orders add column if not exists refunded_at        timestamptz;
alter table public.prodamus_orders add column if not exists refund_days_removed int;

-- 4) Воронка в админке: когда человек впервые открыл страницу «Оплата»
alter table public.profiles add column if not exists pay_viewed_at timestamptz;
