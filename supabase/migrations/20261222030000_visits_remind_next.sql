-- Переключатель «Напомнить о повторном визите» в форме визита (макет 10).
-- По умолчанию напоминания включены, в том числе для уже сохранённых визитов.
alter table public.visits
  add column remind_next boolean not null default true;
