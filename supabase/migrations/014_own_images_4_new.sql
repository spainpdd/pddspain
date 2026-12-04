-- 014: ещё 4 собственные картинки (сгенерированы в Higgsfield) вместо чужих LordOkami.
-- Файлы: public/q-images-own/0036.jpg, 0713.jpg, 0718.jpg, 0747.jpg (480x360).
-- Безопасно и повторяемо: меняет только вопросы, у которых image_url всё ещё старый.
-- Запускать ПОСЛЕ 013_own_images.sql.

update public.questions q
set image_url = m.new_url
from (values
  ('/q-images/0036.jpg', '/q-images-own/0036.jpg'),  -- мопед (шлем)
  ('/q-images/0713.jpg', '/q-images-own/0713.jpg'),  -- автомагистраль, какая полоса
  ('/q-images/0718.jpg', '/q-images-own/0718.jpg'),  -- фургон у сплошной линии
  ('/q-images/0747.jpg', '/q-images-own/0747.jpg')   -- пешеход на переходе
) as m(old_url, new_url)
where q.image_url = m.old_url;
