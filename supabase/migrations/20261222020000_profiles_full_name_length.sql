-- Имя в профиле: не пустое и не длиннее 80 символов (как проверяет клиент).
update public.profiles set full_name = left(trim(full_name), 80) where full_name is not null;
update public.profiles set full_name = null where full_name = '';

alter table public.profiles
  add constraint profiles_full_name_length
  check (full_name is null or length(trim(full_name)) between 1 and 80);
