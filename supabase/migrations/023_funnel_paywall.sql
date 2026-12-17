-- Воронка: когда человек впервые упёрся в платный тест (нажал на закрытый платным тест или проверку).
-- Применять ПОСЛЕ 022. Применить: Supabase → SQL Editor → вставить весь файл → Run.
alter table public.profiles add column if not exists paywall_hit_at timestamptz;
