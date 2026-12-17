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
}
