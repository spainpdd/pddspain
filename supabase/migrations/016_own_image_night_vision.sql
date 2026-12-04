-- Тест 10, вопрос 1 (ночное видение): добавляем собственную картинку
update public.questions
set image_url = '/q-images-own/155888.jpg'
where source = 'lordokami' and source_ref = '155888' and image_url is null;
