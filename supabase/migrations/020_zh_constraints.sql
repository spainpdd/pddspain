-- ============================================================
-- 020: китайский (zh, 简体中文) как язык перевода вопросов и профиля.
-- Расширяет допустимые значения языка. Существующие данные не затрагиваются. Идемпотентно.
-- Применять ПЕРЕД выкладкой кода с китайским (иначе сохранение «中文» в профиле упадёт на проверке),
-- затем загрузить переводы: _translations_zh/021_zh_translations_part1..4.sql.
-- Применить: Supabase → SQL Editor → вставить весь файл → Run  (либо: npm run db:migrate)
-- ============================================================
alter table public.question_translations drop constraint if exists question_translations_lang_check;
alter table public.question_translations
  add constraint question_translations_lang_check check (lang in ('es','en','ru','hy','zh'));

alter table public.profiles drop constraint if exists profiles_trans_lang_check;
alter table public.profiles
  add constraint profiles_trans_lang_check check (trans_lang in ('ru','hy','zh'));
