-- ============================================================
-- 018: несколько бесплатных тестов в день (3 в первый день) + один бесплатный разбор ошибок
-- ============================================================

-- Раньше на пользователя и день приходилась одна запись (ключ user_id + free_date).
-- Теперь записей за день может быть несколько: ключ — (пользователь, день, тест).
alter table public.daily_free_test drop constraint if exists daily_free_test_pkey;
alter table public.daily_free_test add primary key (user_id, free_date, test_number);

-- Когда пользователь без подписки использовал свой единственный бесплатный разбор ошибок (пачка из 5)
alter table public.profiles add column if not exists free_errors_used_at timestamptz;
