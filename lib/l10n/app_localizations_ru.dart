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
}
