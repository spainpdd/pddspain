-- ============================================================
-- Напоминание о неоплаченном заказе (Telegram) + запрос помощи с оплатой.
--  • reminder_sent_at   — когда ушло напоминание по этому заказу (одно на заказ; пока null — напоминание не слали)
--  • reminder_result    — 'sending' (в процессе) | 'sent' | 'blocked' (бот заблокирован / чата нет) | 'failed'
--  • help_requested_at  — человек нажал в напоминании «Нужна помощь»
-- Применять ПОСЛЕ 018. Идемпотентно. Существующие заказы не затрагиваются: у них reminder_sent_at = null,
-- но напоминания идут только по заказам младше 48 часов, так что старые «ждут оплаты» никому не придут.
-- Применить: Supabase → SQL Editor → вставить весь файл → Run  (либо: npm run db:migrate)
-- ============================================================

alter table public.prodamus_orders add column if not exists reminder_sent_at  timestamptz;
alter table public.prodamus_orders add column if not exists reminder_result   text;
alter table public.prodamus_orders add column if not exists help_requested_at timestamptz;

create index if not exists prodamus_orders_pending_idx
  on public.prodamus_orders (created_at) where status = 'pending' and reminder_sent_at is null;
