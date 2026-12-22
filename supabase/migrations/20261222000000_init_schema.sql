-- Начальная схема health_app.
--
-- Справочники (правила осмотров, показатели анализов) общие и доступны
-- вошедшим пользователям только на чтение. Пользовательские таблицы закрыты
-- RLS: каждая строка принадлежит auth.uid() и видна только владельцу.
-- Даты без времени хранятся как date, моменты времени — timestamptz (UTC).

-- ---------------------------------------------------------------------------
-- Справочники
-- ---------------------------------------------------------------------------

create table public.checkup_rules (
  id text primary key,
  title text not null,
  icon_key text not null,
  interval_months int not null check (interval_months > 0),
  sort_order int not null default 0
);

create table public.lab_indicators (
  id text primary key,
  name text not null,
  unit text not null,
  ref_low numeric,
  ref_high numeric,
  sort_order int not null default 0,
  check (ref_low is null or ref_high is null or ref_low <= ref_high)
);

alter table public.checkup_rules enable row level security;
alter table public.lab_indicators enable row level security;

create policy "checkup_rules: read for authenticated"
  on public.checkup_rules for select to authenticated using (true);

create policy "lab_indicators: read for authenticated"
  on public.lab_indicators for select to authenticated using (true);

grant select on public.checkup_rules, public.lab_indicators to authenticated;

insert into public.checkup_rules (id, title, icon_key, interval_months, sort_order) values
  ('therapist',       'Терапевт',      'therapist',  12,  1),
  ('ophthalmologist', 'Окулист',       'eye',        12,  2),
  ('dentist',         'Стоматолог',    'tooth',       6,  3),
  ('blood_test',      'Анализ крови',  'drop',       12,  4),
  ('dermatologist',   'Дерматолог',    'skin',       12,  5),
  ('ecg',             'ЭКГ',           'heart',      12,  6),
  ('fluorography',    'Флюорография',  'lungs',      12,  7),
  ('gynecologist',    'Гинеколог',     'specialist', 12,  8),
  ('urine_test',      'Анализ мочи',   'lab',        12,  9),
  ('glucose',         'Глюкоза крови', 'glucose',    12, 10),
  ('blood_pressure',  'Давление',      'pressure',    6, 11);

insert into public.lab_indicators (id, name, unit, ref_low, ref_high, sort_order) values
  ('hemoglobin',   'Гемоглобин',  'г/л',      120,  160, 1),
  ('ferritin',     'Ферритин',    'мкг/л',     30,  150, 2),
  ('glucose',      'Глюкоза',     'ммоль/л',  3.9,  5.5, 3),
  ('cholesterol',  'Холестерин',  'ммоль/л', null,  5.2, 4),
  ('leukocytes',   'Лейкоциты',   '×10⁹/л',     4,    9, 5),
  ('erythrocytes', 'Эритроциты',  '×10¹²/л',  3.8,  5.1, 6),
  ('platelets',    'Тромбоциты',  '×10⁹/л',   150,  400, 7),
  ('esr',          'СОЭ',         'мм/ч',       2,   15, 8);

-- ---------------------------------------------------------------------------
-- Профиль
-- ---------------------------------------------------------------------------

create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  full_name text,
  created_at timestamptz not null default now()
);

-- Профиль создаётся вместе с пользователем; имя берётся из метаданных signUp.
create function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, full_name)
  values (new.id, nullif(trim(new.raw_user_meta_data ->> 'full_name'), ''));
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---------------------------------------------------------------------------
-- Пользовательские данные
-- ---------------------------------------------------------------------------

create table public.visits (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  date date not null,
  rule_id text references public.checkup_rules (id),
  specialty text not null check (length(trim(specialty)) > 0),
  doctor text,
  clinic text,
  conclusion text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index visits_user_date_idx on public.visits (user_id, date desc);

create table public.visit_attachments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  visit_id uuid not null references public.visits (id) on delete cascade,
  -- Путь в бакете visit-files: <user_id>/<visit_id>/<file>.
  storage_path text not null,
  file_name text not null,
  created_at timestamptz not null default now()
);
create index visit_attachments_visit_idx on public.visit_attachments (visit_id);
create index visit_attachments_user_idx on public.visit_attachments (user_id);

create table public.lab_reports (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  title text not null,
  taken_at date not null,
  created_at timestamptz not null default now()
);
create index lab_reports_user_idx on public.lab_reports (user_id, taken_at desc);

create table public.lab_measurements (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  indicator_id text not null references public.lab_indicators (id),
  value numeric not null check (value > 0),
  taken_at date not null,
  report_id uuid references public.lab_reports (id) on delete set null,
  created_at timestamptz not null default now()
);
create index lab_measurements_user_idx on public.lab_measurements (user_id, indicator_id, taken_at);
create index lab_measurements_report_idx on public.lab_measurements (report_id);

create table public.medications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  name text not null check (length(trim(name)) > 0),
  dosage text not null,
  instruction text,
  times time[] not null check (cardinality(times) > 0),
  start_date date not null,
  -- null — постоянный приём.
  duration_days int check (duration_days > 0),
  created_at timestamptz not null default now()
);
create index medications_user_idx on public.medications (user_id);

create table public.intake_marks (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  medication_id uuid not null references public.medications (id) on delete cascade,
  date date not null,
  time time not null,
  created_at timestamptz not null default now(),
  primary key (medication_id, date, time)
);
create index intake_marks_user_date_idx on public.intake_marks (user_id, date);

-- updated_at для визитов.
create function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create trigger visits_set_updated_at
  before update on public.visits
  for each row execute function public.set_updated_at();

-- ---------------------------------------------------------------------------
-- RLS: строка видна и изменяема только владельцем
-- ---------------------------------------------------------------------------

alter table public.profiles enable row level security;

create policy "profiles: select own" on public.profiles
  for select to authenticated using ((select auth.uid()) = id);
create policy "profiles: update own" on public.profiles
  for update to authenticated
  using ((select auth.uid()) = id) with check ((select auth.uid()) = id);

grant select, update on public.profiles to authenticated;

do $$
declare
  t text;
begin
  foreach t in array array[
    'visits', 'visit_attachments', 'lab_reports', 'lab_measurements',
    'medications', 'intake_marks'
  ] loop
    execute format('alter table public.%I enable row level security', t);
    execute format(
      'create policy "%1$s: select own" on public.%1$I for select to authenticated '
      'using ((select auth.uid()) = user_id)', t);
    execute format(
      'create policy "%1$s: insert own" on public.%1$I for insert to authenticated '
      'with check ((select auth.uid()) = user_id)', t);
    execute format(
      'create policy "%1$s: update own" on public.%1$I for update to authenticated '
      'using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id)', t);
    execute format(
      'create policy "%1$s: delete own" on public.%1$I for delete to authenticated '
      'using ((select auth.uid()) = user_id)', t);
    execute format(
      'grant select, insert, update, delete on public.%I to authenticated', t);
    execute format('revoke all on public.%I from anon', t);
  end loop;
end;
$$;

revoke all on public.profiles, public.checkup_rules, public.lab_indicators from anon;

-- Ссылки между таблицами не должны вести на чужие строки: RLS проверяет только
-- user_id самой строки, поэтому владелец родителя проверяется отдельно.
create function public.assert_same_owner()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  parent_owner uuid;
begin
  if tg_table_name = 'visit_attachments' then
    select user_id into parent_owner from public.visits where id = new.visit_id;
  elsif tg_table_name = 'intake_marks' then
    select user_id into parent_owner from public.medications where id = new.medication_id;
  elsif tg_table_name = 'lab_measurements' then
    if new.report_id is null then
      return new;
    end if;
    select user_id into parent_owner from public.lab_reports where id = new.report_id;
  end if;

  if parent_owner is distinct from new.user_id then
    raise exception 'parent row belongs to another user' using errcode = '42501';
  end if;
  return new;
end;
$$;

create trigger visit_attachments_same_owner
  before insert or update on public.visit_attachments
  for each row execute function public.assert_same_owner();
create trigger intake_marks_same_owner
  before insert or update on public.intake_marks
  for each row execute function public.assert_same_owner();
create trigger lab_measurements_same_owner
  before insert or update on public.lab_measurements
  for each row execute function public.assert_same_owner();

-- ---------------------------------------------------------------------------
-- Storage: приватный бакет для вложений визитов, путь <user_id>/...
-- ---------------------------------------------------------------------------

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'visit-files', 'visit-files', false, 20971520,
  array['image/jpeg', 'image/png', 'image/heic', 'application/pdf']
);

create policy "visit-files: select own" on storage.objects
  for select to authenticated
  using (bucket_id = 'visit-files' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "visit-files: insert own" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'visit-files' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "visit-files: update own" on storage.objects
  for update to authenticated
  using (bucket_id = 'visit-files' and (storage.foldername(name))[1] = (select auth.uid())::text)
  with check (bucket_id = 'visit-files' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "visit-files: delete own" on storage.objects
  for delete to authenticated
  using (bucket_id = 'visit-files' and (storage.foldername(name))[1] = (select auth.uid())::text);
