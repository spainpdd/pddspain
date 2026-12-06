-- 020: подготовка к китайскому (zh) переводу. ПОКА НЕ ПРИМЕНЯТЬ: сначала проверка носителем и правки кода (Lang/TransLang, UI).
-- Расширяет допустимые значения языка. Существующие данные не затрагиваются. Идемпотентно.
alter table public.question_translations drop constraint if exists question_translations_lang_check;
alter table public.question_translations
  add constraint question_translations_lang_check check (lang in ('es','en','ru','hy','zh'));

alter table public.profiles drop constraint if exists profiles_trans_lang_check;
alter table public.profiles
  add constraint profiles_trans_lang_check check (trans_lang in ('ru','hy','zh'));
