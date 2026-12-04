-- Тест 27/в.19 (распознавание знаков), тест 31/в.11 (LDW), тест 8/в.28 (свисток регулировщика)
update public.questions q
set image_url = m.new_url
from (values
  ('709', '/q-images-own/lk-709.jpg'),
  ('821', '/q-images-own/lk-821.jpg'),
  ('148', '/q-images-own/lk-148.jpg')
) as m(ref, new_url)
where q.source = 'lordokami' and q.source_ref = m.ref and q.image_url is null;
