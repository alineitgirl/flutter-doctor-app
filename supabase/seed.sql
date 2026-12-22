-- Локальные демо-данные (только `supabase db reset`, в облако не попадают).
--
-- Пользователь demo@health.local / demo12345. Даты считаются от current_date,
-- так что картина совпадает с демо-режимом приложения: окулист просрочен,
-- стоматолог «скоро», индекс заботы 82 %, ферритин ниже нормы.

do $$
declare
  demo uuid := '00000000-0000-4000-8000-000000000001';
  today date := current_date;
  monday date := current_date - (extract(isodow from current_date)::int - 1);
  v_therapist uuid;
  v_dentist uuid;
  rep uuid;
  m int;
  idx int;
  d3 uuid;
  omega uuid;
  magnesium uuid;
  day date;
begin
  -- Пользователь и email-identity. Пустые строки в token-полях обязательны:
  -- GoTrue не умеет читать NULL в этих колонках.
  insert into auth.users (
    instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data, created_at, updated_at,
    confirmation_token, recovery_token, email_change_token_new, email_change
  ) values (
    '00000000-0000-0000-0000-000000000000', demo, 'authenticated', 'authenticated',
    'demo@health.local', extensions.crypt('demo12345', extensions.gen_salt('bf')), now(),
    '{"provider": "email", "providers": ["email"]}', '{"full_name": "Анна"}',
    now(), now(), '', '', '', ''
  );

  insert into auth.identities (
    id, user_id, provider_id, provider, identity_data, last_sign_in_at, created_at, updated_at
  ) values (
    gen_random_uuid(), demo, demo::text, 'email',
    jsonb_build_object('sub', demo::text, 'email', 'demo@health.local', 'email_verified', true),
    now(), now(), now()
  );

  -- Визиты: по одному на каждое правило плана и один вне плана.
  insert into public.visits (user_id, date, rule_id, specialty, doctor, clinic, conclusion)
  values (demo, (today - interval '8 months')::date, 'therapist', 'Терапевт', 'Н. Попеску',
          'Поликлиника №2',
          'Общий осмотр, направление на анализ крови. Повторный визит через год.')
  returning id into v_therapist;

  insert into public.visits (user_id, date, rule_id, specialty, doctor, clinic, conclusion)
  values (demo, (today - interval '6 months')::date + 14, 'dentist', 'Стоматолог', 'А. Чебан',
          'Dental Plus', 'Профессиональная чистка, контроль через 6 месяцев.')
  returning id into v_dentist;

  insert into public.visits (user_id, date, rule_id, specialty, doctor, clinic, conclusion) values
    (demo, (today - interval '14 months')::date, 'ophthalmologist', 'Окулист', 'Е. Мунтяну',
     'Офтальмологический центр', 'Зрение стабильно, контроль через год.'),
    (demo, (today - interval '9 months')::date, 'blood_test', 'Анализ крови', null,
     'Лаборатория Synevo', null),
    (demo, (today - interval '4 months')::date, 'dermatologist', 'Дерматолог', 'И. Руссу',
     'Клиника «Медлайф»', 'Осмотр родинок, изменений нет.'),
    (demo, (today - interval '5 months')::date, 'ecg', 'ЭКГ', null, 'Поликлиника №2', null),
    (demo, (today - interval '3 months')::date, 'fluorography', 'Флюорография', null,
     'Поликлиника №2', null),
    (demo, (today - interval '6 months')::date, 'gynecologist', 'Гинеколог', null,
     'Клиника «Медлайф»', null),
    (demo, (today - interval '9 months')::date, 'urine_test', 'Анализ мочи', null,
     'Лаборатория Synevo', null),
    (demo, (today - interval '7 months')::date, 'glucose', 'Глюкоза крови', null,
     'Лаборатория Synevo', null),
    (demo, (today - interval '2 months')::date, 'blood_pressure', 'Давление', null, null, '120/80'),
    (demo, (today - interval '5 months')::date, null, 'Невролог', 'В. Боршевски',
     'Поликлиника №2', 'Головные боли напряжения, рекомендован режим сна.');

  -- Вложения: только записи (файлов в Storage нет), чтобы были видны бейджи.
  insert into public.visit_attachments (user_id, visit_id, storage_path, file_name) values
    (demo, v_therapist, demo || '/' || v_therapist || '/napravlenie.pdf', 'napravlenie.pdf'),
    (demo, v_therapist, demo || '/' || v_therapist || '/zaklyuchenie.jpg', 'zaklyuchenie.jpg'),
    (demo, v_dentist, demo || '/' || v_dentist || '/snimok.jpg', 'snimok.jpg');

  -- Анализы: шесть ежемесячных бланков за 5 дней до «месячной даты».
  for m in reverse 5..0 loop
    idx := 5 - m + 1; -- 1 = самый старый
    insert into public.lab_reports (user_id, title, taken_at)
    values (demo, 'Общий анализ крови', (today - make_interval(months => m))::date - 5)
    returning id into rep;

    insert into public.lab_measurements (user_id, indicator_id, value, taken_at, report_id)
    select demo, s.indicator_id, s.vals[idx], (today - make_interval(months => m))::date - 5, rep
    from (values
      ('hemoglobin',  array[118, 122, 124, 121, 126, 128]::numeric[]),
      ('ferritin',    array[38, 31, 26, 22, 17, 14]::numeric[]),
      ('glucose',     array[5.3, 4.9, 5.1, 4.6, 4.8, 5.1]::numeric[]),
      ('cholesterol', array[5.6, 5.4, 5.0, 5.0, 4.9, 4.8]::numeric[])
    ) as s(indicator_id, vals);

    if m = 0 then
      insert into public.lab_measurements (user_id, indicator_id, value, taken_at, report_id)
      values
        (demo, 'leukocytes', 6.2, today - 5, rep),
        (demo, 'erythrocytes', 4.5, today - 5, rep),
        (demo, 'platelets', 245, today - 5, rep),
        (demo, 'esr', 8, today - 5, rep);
    end if;
  end loop;

  -- Лекарства: D3 (18 из 30 дней), омега-3 постоянно, магний (7 из 14).
  insert into public.medications (user_id, name, dosage, instruction, times, start_date, duration_days)
  values (demo, 'Витамин D3', '1 капсула', 'после еды', array['09:00']::time[], today - 18, 30)
  returning id into d3;
  insert into public.medications (user_id, name, dosage, instruction, times, start_date, duration_days)
  values (demo, 'Омега-3', '1 капсула', 'с обедом', array['14:00']::time[], today - 60, null)
  returning id into omega;
  insert into public.medications (user_id, name, dosage, instruction, times, start_date, duration_days)
  values (demo, 'Магний B6', '2 таблетки', 'перед сном', array['21:00']::time[], today - 7, 14)
  returning id into magnesium;

  -- Прошедшие дни текущей недели приняты полностью, сегодня 2 из 3.
  day := monday;
  while day < today loop
    insert into public.intake_marks (user_id, medication_id, date, time) values
      (demo, d3, day, '09:00'),
      (demo, omega, day, '14:00'),
      (demo, magnesium, day, '21:00');
    day := day + 1;
  end loop;
  insert into public.intake_marks (user_id, medication_id, date, time) values
    (demo, d3, today, '09:00'),
    (demo, omega, today, '14:00');
end;
$$;
