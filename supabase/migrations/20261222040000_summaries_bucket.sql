-- Сводки для врача: PDF по временной подписанной ссылке (QR на экране 12).
-- Бакет приватный, путь <user_id>/<uuid>.pdf; доступ только владельцу,
-- посторонние открывают файл лишь по подписанной ссылке со сроком действия.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('summaries', 'summaries', false, 10485760, array['application/pdf']);

create policy "summaries: select own" on storage.objects
  for select to authenticated
  using (bucket_id = 'summaries' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "summaries: insert own" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'summaries' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "summaries: update own" on storage.objects
  for update to authenticated
  using (bucket_id = 'summaries' and (storage.foldername(name))[1] = (select auth.uid())::text)
  with check (bucket_id = 'summaries' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "summaries: delete own" on storage.objects
  for delete to authenticated
  using (bucket_id = 'summaries' and (storage.foldername(name))[1] = (select auth.uid())::text);
