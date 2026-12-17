// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appTitle => 'Sănătate';

  @override
  String get navHome => 'Acasă';

  @override
  String get navPlan => 'Plan';

  @override
  String get navLabs => 'Analize';

  @override
  String get navMeds => 'Medicamente';

  @override
  String get navProfile => 'Profil';

  @override
  String get screenOnboarding => 'Bun venit';

  @override
  String get screenLogin => 'Autentificare';

  @override
  String get screenHome => 'Acasă';

  @override
  String get screenPlan => 'Planul controalelor';

  @override
  String get screenVisits => 'Jurnalul vizitelor';

  @override
  String get screenNewVisit => 'Vizită nouă';

  @override
  String get screenLabs => 'Analize';

  @override
  String get screenIndicator => 'Evoluția indicatorului';

  @override
  String get screenScan => 'Scanarea buletinului';

  @override
  String get screenReview => 'Verificarea datelor';

  @override
  String get screenMeds => 'Medicamente';

  @override
  String get screenSummary => 'Rezumat pentru medic';

  @override
  String get screenProfile => 'Profil și date';

  @override
  String get placeholderInProgress => 'Ecran în dezvoltare';

  @override
  String get commonRetry => 'Reîncearcă';

  @override
  String get commonLoadError => 'Nu s-au putut încărca datele';

  @override
  String get statusOk => 'În regulă';

  @override
  String get statusSoon => 'În curând';

  @override
  String get statusOverdue => 'Restant';

  @override
  String get planFilterAll => 'Toate';

  @override
  String get planEmpty => 'Niciun punct cu acest statut';

  @override
  String planOkOf(int ok, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total de puncte',
      few: '$total puncte',
      one: '$total punct',
    );
    return '$ok din $_temp0 în regulă';
  }

  @override
  String careIndexSemantics(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '$percent la sută',
      few: '$percent la sută',
      one: '$percent la sută',
    );
    return 'Indicele de grijă: $_temp0';
  }

  @override
  String get planNoVisits => 'Încă nu au fost vizite';

  @override
  String planLastVisitMonthsAgo(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'acum $months de luni',
      few: 'acum $months luni',
      one: 'acum o lună',
      zero: 'luna aceasta',
    );
    return 'Ultima vizită $_temp0';
  }

  @override
  String get planDueToday => 'Astăzi';

  @override
  String planDueInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days de zile',
      few: '$days zile',
      one: 'o zi',
    );
    return 'Peste $_temp0';
  }

  @override
  String planDueInWeeks(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks de săptămâni',
      few: '$weeks săptămâni',
      one: 'o săptămână',
    );
    return 'Peste $_temp0';
  }

  @override
  String get planEveryYear => 'anual';

  @override
  String get planEveryHalfYear => 'o dată la șase luni';

  @override
  String planEveryMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months de luni',
      few: '$months luni',
      one: '$months lună',
    );
    return 'o dată la $_temp0';
  }

  @override
  String planNextIn(String month, String year) {
    String _temp0 = intl.Intl.selectLogic(month, {
      'm1': 'ianuarie',
      'm2': 'februarie',
      'm3': 'martie',
      'm4': 'aprilie',
      'm5': 'mai',
      'm6': 'iunie',
      'm7': 'iulie',
      'm8': 'august',
      'm9': 'septembrie',
      'm10': 'octombrie',
      'm11': 'noiembrie',
      'm12': 'decembrie',
      'other': '',
    });
    return 'Următorul în $_temp0 $year';
  }
}
