-- Проверка изоляции данных (RLS). Запуск: npx supabase test db
begin;
create extension if not exists pgtap with schema extensions;

select plan(33);

-- Два пользователя; профили создаёт триггер.
insert into auth.users (id, aud, role, email, raw_user_meta_data)
values
  ('11111111-1111-4111-8111-111111111111', 'authenticated', 'authenticated', 'a@test.local', '{"full_name": "A"}'),
  ('22222222-2222-4222-8222-222222222222', 'authenticated', 'authenticated', 'b@test.local', '{}');

select is(
  (select full_name from public.profiles where id = '11111111-1111-4111-8111-111111111111'),
  'A', 'profile is created from signUp metadata'
);

-- Данные пользователя A.
set local role authenticated;
set local request.jwt.claims = '{"sub": "11111111-1111-4111-8111-111111111111", "role": "authenticated"}';

insert into public.visits (id, date, rule_id, specialty)
values ('aaaaaaaa-0000-4000-8000-000000000001', current_date, 'therapist', 'Терапевт');
insert into public.visit_attachments (visit_id, storage_path, file_name)
values (
  'aaaaaaaa-0000-4000-8000-000000000001',
  '11111111-1111-4111-8111-111111111111/aaaaaaaa-0000-4000-8000-000000000001/x.pdf',
  'x.pdf'
);

-- Файл в своей папке бакета.
insert into storage.objects (bucket_id, name)
values ('visit-files', '11111111-1111-4111-8111-111111111111/aaaaaaaa-0000-4000-8000-000000000001/x.pdf');
-- Сводка для врача в своей папке.
insert into storage.objects (bucket_id, name)
values ('summaries', '11111111-1111-4111-8111-111111111111/s.pdf');
insert into public.lab_reports (id, title, taken_at)
values ('aaaaaaaa-0000-4000-8000-000000000002', 'ОАК', current_date);
insert into public.lab_measurements (indicator_id, value, taken_at, report_id)
values ('ferritin', 14, current_date, 'aaaaaaaa-0000-4000-8000-000000000002');
insert into public.medications (id, name, dosage, times, start_date)
values ('aaaaaaaa-0000-4000-8000-000000000003', 'D3', '1 капсула', array['09:00']::time[], current_date);
insert into public.intake_marks (medication_id, date, time)
values ('aaaaaaaa-0000-4000-8000-000000000003', current_date, '09:00');

select is((select count(*)::int from public.visits), 1, 'A sees own visit');
select is(
  (select remind_next from public.visits limit 1), true,
  'visit reminder is on by default'
);
select lives_ok(
  $$update public.profiles set full_name = 'Анна Руссу'
    where id = '11111111-1111-4111-8111-111111111111'$$,
  'A can rename own profile'
);
select throws_ok(
  $$update public.profiles set full_name = repeat('я', 81)
    where id = '11111111-1111-4111-8111-111111111111'$$,
  '23514', null, 'profile name is at most 80 characters'
);
select throws_ok(
  $$insert into public.visit_attachments (visit_id, storage_path, file_name)
    values ('aaaaaaaa-0000-4000-8000-000000000001', 'someone-else/x.pdf', 'x.pdf')$$,
  '23514', null, 'attachment path must start with owner and visit'
);
select is((select count(*)::int from public.checkup_rules), 11, 'A reads checkup rules');
select is((select count(*)::int from public.lab_indicators), 8, 'A reads lab indicators');
select is(
  (select user_id from public.visits limit 1),
  '11111111-1111-4111-8111-111111111111'::uuid,
  'user_id defaults to auth.uid()'
);

-- Пользователь B ничего из этого не видит и не может изменить.
set local request.jwt.claims = '{"sub": "22222222-2222-4222-8222-222222222222", "role": "authenticated"}';

select is((select count(*)::int from public.visits), 0, 'B does not see visits of A');
select is((select count(*)::int from public.visit_attachments), 0, 'B does not see attachments of A');
select is((select count(*)::int from public.lab_reports), 0, 'B does not see lab reports of A');
select is((select count(*)::int from public.lab_measurements), 0, 'B does not see measurements of A');
select is((select count(*)::int from public.medications), 0, 'B does not see medications of A');
select is((select count(*)::int from public.intake_marks), 0, 'B does not see intake marks of A');
select is((select count(*)::int from public.profiles), 1, 'B sees only own profile');
select is(
  (select count(*)::int from storage.objects where bucket_id = 'visit-files'),
  0, 'B does not see files of A'
);
select throws_ok(
  $$insert into storage.objects (bucket_id, name)
    values ('visit-files', '11111111-1111-4111-8111-111111111111/aaaaaaaa-0000-4000-8000-000000000001/evil.pdf')$$,
  '42501', null, 'B cannot upload into the folder of A'
);
select is(
  (select count(*)::int from storage.objects where bucket_id = 'summaries'),
  0, 'B does not see summaries of A'
);
select throws_ok(
  $$insert into storage.objects (bucket_id, name)
    values ('summaries', '11111111-1111-4111-8111-111111111111/evil.pdf')$$,
  '42501', null, 'B cannot upload a summary into the folder of A'
);

update public.visits set conclusion = 'hacked';
delete from public.medications;

select throws_ok(
  $$insert into public.visits (user_id, date, specialty)
    values ('11111111-1111-4111-8111-111111111111', current_date, 'X')$$,
  '42501', null, 'B cannot insert rows for A'
);
select throws_ok(
  $$insert into public.intake_marks (medication_id, date, time)
    values ('aaaaaaaa-0000-4000-8000-000000000003', current_date, '10:00')$$,
  '42501', null, 'B cannot mark intake of medication of A'
);
select throws_ok(
  $$insert into public.lab_measurements (indicator_id, value, taken_at, report_id)
    values ('ferritin', 10, current_date, 'aaaaaaaa-0000-4000-8000-000000000002')$$,
  '42501', null, 'B cannot attach measurement to report of A'
);
select throws_ok(
  $$insert into public.checkup_rules (id, title, icon_key, interval_months)
    values ('x', 'X', 'x', 1)$$,
  '42501', null, 'B cannot change reference data'
);

-- Аноним не видит ничего.
set local role anon;
set local request.jwt.claims = '{"role": "anon"}';

select throws_ok('select * from public.visits', '42501', null, 'anon cannot read visits');
select throws_ok('select * from public.checkup_rules', '42501', null, 'anon cannot read rules');

-- Попытки B ничего не изменили у A.
set local role authenticated;
set local request.jwt.claims = '{"sub": "11111111-1111-4111-8111-111111111111", "role": "authenticated"}';

select is((select conclusion from public.visits limit 1), null, 'update by B had no effect');
select is((select count(*)::int from public.medications), 1, 'delete by B had no effect');
select is(
  (select count(*)::int from storage.objects where bucket_id = 'visit-files'),
  1, 'A sees own file'
);

-- Удаление пользователя удаляет все его данные.
reset role;
select is(
  (select public from storage.buckets where id = 'summaries'), false,
  'summaries bucket is private'
);
select is(
  (select count(*)::int from storage.objects where bucket_id = 'summaries'),
  1, 'summary of A is stored'
);
delete from auth.users where id = '11111111-1111-4111-8111-111111111111';
select is((select count(*)::int from public.visits), 0, 'visits are removed with the user');
select is((select count(*)::int from public.lab_measurements), 0, 'measurements are removed with the user');

select * from finish();
rollback;
