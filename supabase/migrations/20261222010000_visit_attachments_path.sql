-- Путь файла вложения обязан начинаться с <user_id>/<visit_id>/.
--
-- Политики Storage пускают пользователя только в его папку, а это
-- ограничение не даёт записать в таблицу путь к чужому файлу или к файлу
-- другого визита. Удаление визита или аккаунта тогда точно находит все
-- его файлы по префиксу.
alter table public.visit_attachments
  add constraint visit_attachments_path_owner check (
    split_part(storage_path, '/', 1) = user_id::text
    and split_part(storage_path, '/', 2) = visit_id::text
    and split_part(storage_path, '/', 3) <> ''
  );
