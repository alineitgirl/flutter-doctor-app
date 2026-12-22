// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Здоровье';

  @override
  String get navHome => 'Главная';

  @override
  String get navPlan => 'План';

  @override
  String get navLabs => 'Анализы';

  @override
  String get navMeds => 'Лекарства';

  @override
  String get navProfile => 'Профиль';

  @override
  String get screenOnboarding => 'Приветствие';

  @override
  String get screenLogin => 'Вход';

  @override
  String get screenHome => 'Главная';

  @override
  String get screenPlan => 'План осмотров';

  @override
  String get screenVisits => 'Журнал визитов';

  @override
  String get screenNewVisit => 'Новый визит';

  @override
  String get screenLabs => 'Анализы';

  @override
  String get screenIndicator => 'Динамика показателя';

  @override
  String get screenScan => 'Сканирование бланка';

  @override
  String get screenReview => 'Проверка данных';

  @override
  String get screenMeds => 'Лекарства';

  @override
  String get screenSummary => 'Сводка для врача';

  @override
  String get screenProfile => 'Профиль и данные';

  @override
  String get placeholderInProgress => 'Экран в разработке';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get commonLoadError => 'Не удалось загрузить данные';

  @override
  String get statusOk => 'В порядке';

  @override
  String get statusSoon => 'Скоро';

  @override
  String get statusOverdue => 'Просрочено';

  @override
  String get planFilterAll => 'Все';

  @override
  String get planEmpty => 'Нет пунктов с таким статусом';

  @override
  String planOkOf(int ok, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total пунктов',
      one: '$total пункта',
    );
    return '$ok из $_temp0 в порядке';
  }

  @override
  String careIndexSemantics(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '$percent процентов',
      few: '$percent процента',
      one: '$percent процент',
    );
    return 'Индекс заботы: $_temp0';
  }

  @override
  String get planNoVisits => 'Визитов ещё не было';

  @override
  String planLastVisitMonthsAgo(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months месяцев назад',
      few: '$months месяца назад',
      one: '$months месяц назад',
      zero: 'в этом месяце',
    );
    return 'Был $_temp0';
  }

  @override
  String get planDueToday => 'Сегодня';

  @override
  String planDueInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дней',
      few: '$days дня',
      one: '$days день',
    );
    return 'Через $_temp0';
  }

  @override
  String planDueInWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks недель',
      few: '$weeks недели',
      one: '$weeks неделю',
    );
    return 'Через $_temp0';
  }

  @override
  String get planEveryYear => 'раз в год';

  @override
  String get planEveryHalfYear => 'раз в полгода';

  @override
  String planEveryMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months месяцев',
      few: '$months месяца',
      one: '$months месяц',
    );
    return 'раз в $_temp0';
  }

  @override
  String planNextIn(String month, String year) {
    String _temp0 = intl.Intl.selectLogic(month, {
      'm1': 'в январе',
      'm2': 'в феврале',
      'm3': 'в марте',
      'm4': 'в апреле',
      'm5': 'в мае',
      'm6': 'в июне',
      'm7': 'в июле',
      'm8': 'в августе',
      'm9': 'в сентябре',
      'm10': 'в октябре',
      'm11': 'в ноябре',
      'm12': 'в декабре',
      'other': '',
    });
    return 'Следующий $_temp0 $year';
  }

  @override
  String get commonSave => 'Сохранить';

  @override
  String get commonSaveError => 'Не удалось сохранить изменения';

  @override
  String get validationRequired => 'Обязательное поле';

  @override
  String get validationPositiveNumber => 'Введите целое число больше нуля';

  @override
  String medsTakenToday(int taken, int total) {
    return 'Сегодня принято $taken из $total';
  }

  @override
  String get medsToday => 'Сегодня';

  @override
  String get medsCourses => 'Курсы';

  @override
  String get medsNoDoses => 'На этот день приёмов нет';

  @override
  String get medsMark => 'Отметить';

  @override
  String get medsTakenUndo => 'Принято. Нажмите, чтобы снять отметку';

  @override
  String medsCourseDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дней',
      few: '$days дня',
      one: '$days день',
    );
    return '$_temp0';
  }

  @override
  String medsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Осталось $days дней',
      few: 'Осталось $days дня',
      one: 'Остался $days день',
      zero: 'Курс завершён',
    );
    return '$_temp0';
  }

  @override
  String medsCourseProgressSemantics(int percent) {
    return 'Курс пройден: $percent %';
  }

  @override
  String get medsAdd => 'Добавить лекарство';

  @override
  String get medsFieldName => 'Название';

  @override
  String get medsFieldDosage => 'Дозировка';

  @override
  String get medsFieldDosageHint => 'Например, 1 таблетка';

  @override
  String get medsFieldInstruction => 'Указание';

  @override
  String get medsFieldInstructionHint => 'Например, после еды';

  @override
  String get medsFieldTimes => 'Время приёма';

  @override
  String get medsAddTime => 'Добавить время';

  @override
  String medsRemoveTime(String time) {
    return 'Удалить время $time';
  }

  @override
  String get medsTimesRequired => 'Добавьте хотя бы одно время приёма';

  @override
  String get medsFieldStart => 'Дата начала';

  @override
  String get medsFieldDuration => 'Длительность курса, дней';

  @override
  String get medsDurationHint => 'Оставьте пустым для постоянного приёма';

  @override
  String get homeGreetingMorning => 'Доброе утро';

  @override
  String get homeGreetingDay => 'Добрый день';

  @override
  String get homeGreetingEvening => 'Добрый вечер';

  @override
  String get homeGreetingNight => 'Доброй ночи';

  @override
  String get homeTitle => 'Ваше здоровье';

  @override
  String get homeCareIndex => 'Индекс заботы';

  @override
  String homePlanOkOf(int ok, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total пунктов',
      one: '$total пункта',
    );
    return '$ok из $_temp0 плана в порядке';
  }

  @override
  String get homeOpenPlan => 'Открыть план';

  @override
  String get homeAttention => 'Требует внимания';

  @override
  String get homeSeeAll => 'Все';

  @override
  String get homeNextDose => 'Следующий приём';

  @override
  String homeDoseToday(String time) {
    return 'Сегодня в $time';
  }

  @override
  String homeDoseTomorrow(String time) {
    return 'Завтра в $time';
  }

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonBack => 'Назад';

  @override
  String visitsPerYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'визитов за год',
      few: 'визита за год',
      one: 'визит за год',
    );
    return '$_temp0';
  }

  @override
  String get visitsWithDocuments => 'с документами';

  @override
  String visitsAttachments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String get visitsEmpty => 'Визитов пока нет';

  @override
  String get visitsAdd => 'Добавить визит';

  @override
  String get visitEdit => 'Визит';

  @override
  String get visitFieldSpecialty => 'Специальность';

  @override
  String get visitOtherSpecialist => 'Другой специалист';

  @override
  String get visitFieldSpecialtyName => 'Какой специалист';

  @override
  String get visitFieldDoctor => 'Врач';

  @override
  String get visitFieldDoctorHint => 'Например, Е. Мунтяну';

  @override
  String get visitFieldDate => 'Дата';

  @override
  String get visitFieldClinic => 'Клиника';

  @override
  String get visitFieldConclusion => 'Заключение врача';

  @override
  String get visitNextCheckup => 'Следующий осмотр по плану';

  @override
  String visitNextCheckupIn(int months, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months месяцев',
      few: '$months месяца',
      one: '$months месяц',
    );
    return 'Через $_temp0 · $date';
  }

  @override
  String get visitSave => 'Сохранить визит';

  @override
  String get visitDelete => 'Удалить визит';

  @override
  String get visitDeleteConfirm =>
      'Удалить этот визит? План осмотров будет пересчитан.';

  @override
  String get visitDeleteAction => 'Удалить';

  @override
  String get visitNotFound => 'Визит не найден';

  @override
  String get labsSubtitle => 'Динамика ваших показателей';

  @override
  String get labsScanPrompt => 'Сфотографируйте бланк анализов';

  @override
  String get labsScan => 'Сканировать';

  @override
  String get labsIndicators => 'Показатели';

  @override
  String get labsLatestReport => 'Последний бланк';

  @override
  String labsReportMeta(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count показателей',
      few: '$count показателя',
      one: '$count показатель',
    );
    return '$date · $_temp0';
  }

  @override
  String labsOutOfRange(int count) {
    return '$count вне нормы';
  }

  @override
  String get labsAllNormal => 'Всё в норме';

  @override
  String get labsEmpty =>
      'Результатов пока нет. Отсканируйте бланк или добавьте значение на экране показателя.';

  @override
  String get rangeNormal => 'В порядке';

  @override
  String get rangeLow => 'Ниже нормы';

  @override
  String get rangeHigh => 'Выше нормы';

  @override
  String rangeBoth(String low, String high) {
    return 'норма $low–$high';
  }

  @override
  String rangeUpTo(String high) {
    return 'норма до $high';
  }

  @override
  String rangeFrom(String low) {
    return 'норма от $low';
  }

  @override
  String indicatorLatest(String date) {
    return 'Последнее · $date';
  }

  @override
  String get indicatorPeriod => 'Период';

  @override
  String get labPeriod3m => '3 мес';

  @override
  String get labPeriod6m => '6 мес';

  @override
  String get labPeriodYear => 'Год';

  @override
  String get labPeriodAll => 'Всё';

  @override
  String get indicatorNoData => 'За этот период значений нет';

  @override
  String get indicatorHintLow =>
      'Значение ниже референса. Покажите динамику врачу: это не диагноз, а повод обсудить.';

  @override
  String get indicatorHintHigh =>
      'Значение выше референса. Покажите динамику врачу: это не диагноз, а повод обсудить.';

  @override
  String get indicatorAddValue => 'Добавить значение';

  @override
  String indicatorFieldValue(String unit) {
    return 'Значение, $unit';
  }

  @override
  String get indicatorFieldDate => 'Дата анализа';

  @override
  String indicatorChartLabel(
    String name,
    String first,
    String last,
    String unit,
  ) {
    return 'График: $name, от $first до $last $unit';
  }

  @override
  String get indicatorNotFound => 'Показатель не найден';

  @override
  String get validationNumber => 'Введите число больше нуля';

  @override
  String get onboardingTitle => 'Здоровье под контролем';

  @override
  String get onboardingBody =>
      'Напоминания об осмотрах, анализы с графиками и лекарства: всё в одном приложении, а данные защищены.';

  @override
  String get onboardingStart => 'Начать';

  @override
  String get onboardingHaveAccount => 'У меня уже есть аккаунт';

  @override
  String get onboardingCardBlood => 'Анализ крови';

  @override
  String get onboardingCardBloodStatus => 'В порядке';

  @override
  String get onboardingCardD3 => 'Витамин D3';

  @override
  String get onboardingCardD3Time => 'Сегодня, 09:00';

  @override
  String get onboardingCardDentist => 'Стоматолог';

  @override
  String get onboardingCardDentistStatus => 'Через 2 недели';

  @override
  String get loginTitle => 'С возвращением';

  @override
  String get loginSubtitle => 'Войдите, чтобы увидеть свой план осмотров';

  @override
  String get signUpTitle => 'Создать аккаунт';

  @override
  String get signUpSubtitle =>
      'Аккаунт нужен, чтобы данные хранились защищённо';

  @override
  String get authName => 'Имя';

  @override
  String get authEmail => 'Эл. почта';

  @override
  String get authPassword => 'Пароль';

  @override
  String get authShowPassword => 'Показать пароль';

  @override
  String get authHidePassword => 'Скрыть пароль';

  @override
  String get authSignIn => 'Войти';

  @override
  String get authSignUp => 'Создать аккаунт';

  @override
  String get authNoAccount => 'Нет аккаунта?';

  @override
  String get authCreate => 'Создать';

  @override
  String get authHaveAccount => 'Уже есть аккаунт?';

  @override
  String get authToSignIn => 'Войти';

  @override
  String get authForgot => 'Забыли пароль?';

  @override
  String get authResetTitle => 'Сброс пароля';

  @override
  String get authResetBody => 'Отправим ссылку для сброса на эту почту.';

  @override
  String get authResetSend => 'Отправить';

  @override
  String get authResetSent => 'Письмо отправлено, проверьте почту';

  @override
  String get authErrorInvalidCredentials => 'Неверная почта или пароль';

  @override
  String get authErrorEmailTaken => 'Аккаунт с этой почтой уже есть';

  @override
  String get authErrorUnknown => 'Не получилось, попробуйте ещё раз';

  @override
  String get errorNetwork =>
      'Нет связи с сервером. Проверьте интернет и попробуйте снова';

  @override
  String get validationEmail => 'Введите корректную почту';

  @override
  String validationPasswordShort(int min) {
    return 'Не меньше $min символов';
  }

  @override
  String get authSignOut => 'Выйти';

  @override
  String get visitAttach => 'Прикрепить заключение или снимок';

  @override
  String get attachCamera => 'Сфотографировать';

  @override
  String get attachGallery => 'Выбрать фото';

  @override
  String get attachPdf => 'Выбрать PDF';

  @override
  String attachRemove(String name) {
    return 'Убрать файл $name';
  }

  @override
  String attachPending(String size) {
    return 'Загрузится при сохранении · $size';
  }

  @override
  String attachSizeKb(int kb) {
    return '$kb КБ';
  }

  @override
  String attachSizeMb(String mb) {
    return '$mb МБ';
  }

  @override
  String get attachUnsupported =>
      'Можно прикрепить фото (JPG, PNG, HEIC) или PDF';

  @override
  String attachTooLarge(int mb) {
    return 'Файл больше $mb МБ';
  }

  @override
  String attachTooMany(int count) {
    return 'К визиту можно прикрепить не больше $count файлов';
  }

  @override
  String get attachPickError =>
      'Не удалось выбрать файл. Проверьте доступ к камере и фото';

  @override
  String get attachNotSaved =>
      'Визит сохранён, но часть файлов не загрузилась. Откройте визит и прикрепите их снова';

  @override
  String get attachOpenError => 'Не удалось открыть файл';

  @override
  String get attachNotFound => 'Файл не найден в хранилище';

  @override
  String get profilePersonalData => 'Личные данные';

  @override
  String get profileLanguage => 'Язык';

  @override
  String get languageRu => 'Русский';

  @override
  String get languageRo => 'Română';

  @override
  String get profileBiometric => 'Вход по отпечатку';

  @override
  String get profileBiometricUnavailable =>
      'Недоступно: на устройстве не настроен отпечаток или лицо';

  @override
  String get profileNotifications => 'Уведомления';

  @override
  String get profileNotificationsHint => 'Напоминания о лекарствах и осмотрах';

  @override
  String get profileSignOutConfirm => 'Выйти из аккаунта?';

  @override
  String get personalDataSave => 'Сохранить';

  @override
  String get biometricReason =>
      'Подтвердите, что это вы, чтобы открыть приложение';

  @override
  String get biometricEnableReason =>
      'Подтвердите, чтобы включить вход по отпечатку';

  @override
  String get biometricFailed => 'Не удалось подтвердить. Попробуйте ещё раз';

  @override
  String get lockTitle => 'Данные защищены';

  @override
  String get lockBody => 'Приложите палец к сканеру, чтобы продолжить';

  @override
  String get lockUnlock => 'Разблокировать';

  @override
  String get lockSignOut => 'Выйти и войти по паролю';

  @override
  String get reminderChannelName => 'Напоминания';

  @override
  String get reminderChannelDescription => 'Приёмы лекарств и сроки осмотров';

  @override
  String reminderDoseTitle(String name, String dosage) {
    return '$name · $dosage';
  }

  @override
  String reminderDoseBody(String time) {
    return 'Время приёма $time';
  }

  @override
  String reminderCheckupSoon(String title) {
    return 'Через месяц подходит срок: $title';
  }

  @override
  String reminderCheckupDue(String title) {
    return 'Подошёл срок осмотра: $title';
  }

  @override
  String reminderCheckupOverdue(String title) {
    return 'Срок осмотра прошёл: $title';
  }

  @override
  String get reminderCheckupBody =>
      'Откройте план осмотров, чтобы посмотреть подробности';

  @override
  String get visitRemindNext => 'Напомнить о повторном визите';

  @override
  String get notificationsPermissionDenied =>
      'Разрешите уведомления для приложения в настройках телефона';

  @override
  String get profileNotificationsBlocked => 'Запрещены в настройках телефона';

  @override
  String get summaryHeading => 'МЕДИЦИНСКАЯ СВОДКА';

  @override
  String get summaryPdfTitle => 'Медицинская сводка';

  @override
  String summaryGenerated(String date) {
    return 'Сформирована $date';
  }

  @override
  String get summaryNoName => 'Пациент';

  @override
  String get summaryIncludeLabs => 'Результаты анализов';

  @override
  String get summaryIncludeMeds => 'Лекарства';

  @override
  String get summaryIncludeVisits => 'Журнал визитов';

  @override
  String get summarySharePdf => 'Поделиться PDF';

  @override
  String get summaryShowQr => 'Показать QR';

  @override
  String summaryChecks(int ok, int total) {
    return 'Осмотры: $ok из $total в порядке';
  }

  @override
  String summaryMedsLine(String names) {
    return 'Лекарства: $names';
  }

  @override
  String summaryLabLine(String name, String value, String unit) {
    return '$name: $value $unit';
  }

  @override
  String get summaryTrendUp => '↑ за 6 мес';

  @override
  String get summaryTrendDown => '↓ за 6 мес';

  @override
  String get summaryQrTitle => 'Покажите QR врачу';

  @override
  String summaryQrBody(String time) {
    return 'По ссылке откроется PDF-сводка. Ссылка действует до $time.';
  }

  @override
  String get summaryQrRevoke => 'Отозвать ссылку';

  @override
  String get summaryQrRevoked => 'Ссылка отозвана';

  @override
  String get summaryQrUnavailable =>
      'Ссылка доступна только при подключённом Supabase';

  @override
  String get summaryError => 'Не удалось подготовить сводку';

  @override
  String get summaryLabsSection => 'Результаты анализов';

  @override
  String get summaryMedsSection => 'Лекарства';

  @override
  String get summaryPlanSection => 'План профилактических осмотров';

  @override
  String get summaryVisitsSection => 'Журнал визитов';

  @override
  String get summaryColIndicator => 'Показатель';

  @override
  String get summaryColValue => 'Значение';

  @override
  String get summaryColRef => 'Референс';

  @override
  String get summaryColDate => 'Дата';

  @override
  String get summaryColStatus => 'Отметка';

  @override
  String get summaryColTrend => 'За 6 мес';

  @override
  String get summaryColMed => 'Лекарство';

  @override
  String get summaryColDosage => 'Дозировка';

  @override
  String get summaryColTimes => 'Время приёма';

  @override
  String get summaryColCourse => 'Курс';

  @override
  String get summaryColCheckup => 'Осмотр';

  @override
  String get summaryColLastVisit => 'Последний визит';

  @override
  String get summaryColNextDue => 'Срок';

  @override
  String get summaryTrendUpShort => '↑ рост';

  @override
  String get summaryTrendDownShort => '↓ снижение';

  @override
  String get summaryTrendStable => 'без изменений';

  @override
  String summaryCourseDay(int day, int total) {
    return 'день $day из $total';
  }

  @override
  String get summaryPermanent => 'постоянно';

  @override
  String get summaryEmptySection => 'Нет данных';

  @override
  String get summaryDisclaimer =>
      'Сводка сформирована приложением по данным, которые ввёл пользователь. Не является медицинским заключением.';

  @override
  String summaryPage(int page, int total) {
    return 'Стр. $page из $total';
  }
}
