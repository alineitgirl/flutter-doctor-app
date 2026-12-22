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

  @override
  String get commonSave => 'Salvează';

  @override
  String get commonSaveError => 'Nu s-au putut salva modificările';

  @override
  String get validationRequired => 'Câmp obligatoriu';

  @override
  String get validationPositiveNumber =>
      'Introduceți un număr întreg mai mare decât zero';

  @override
  String medsTakenToday(int taken, int total) {
    return 'Astăzi luate $taken din $total';
  }

  @override
  String get medsToday => 'Astăzi';

  @override
  String get medsCourses => 'Cure';

  @override
  String get medsNoDoses => 'Nicio administrare în această zi';

  @override
  String get medsMark => 'Marchează';

  @override
  String get medsTakenUndo => 'Luat. Apăsați pentru a anula';

  @override
  String medsCourseDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days de zile',
      few: '$days zile',
      one: '$days zi',
    );
    return '$_temp0';
  }

  @override
  String medsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Au rămas $days de zile',
      few: 'Au rămas $days zile',
      one: 'A rămas $days zi',
      zero: 'Cură încheiată',
    );
    return '$_temp0';
  }

  @override
  String medsCourseProgressSemantics(int percent) {
    return 'Cură parcursă: $percent %';
  }

  @override
  String get medsAdd => 'Adaugă medicament';

  @override
  String get medsFieldName => 'Denumire';

  @override
  String get medsFieldDosage => 'Doză';

  @override
  String get medsFieldDosageHint => 'De exemplu, 1 comprimat';

  @override
  String get medsFieldInstruction => 'Indicație';

  @override
  String get medsFieldInstructionHint => 'De exemplu, după masă';

  @override
  String get medsFieldTimes => 'Ora administrării';

  @override
  String get medsAddTime => 'Adaugă ora';

  @override
  String medsRemoveTime(String time) {
    return 'Elimină ora $time';
  }

  @override
  String get medsTimesRequired => 'Adăugați cel puțin o oră de administrare';

  @override
  String get medsFieldStart => 'Data începerii';

  @override
  String get medsFieldDuration => 'Durata curei, zile';

  @override
  String get medsDurationHint => 'Lăsați gol pentru administrare permanentă';

  @override
  String get homeGreetingMorning => 'Bună dimineața';

  @override
  String get homeGreetingDay => 'Bună ziua';

  @override
  String get homeGreetingEvening => 'Bună seara';

  @override
  String get homeGreetingNight => 'Noapte bună';

  @override
  String get homeTitle => 'Sănătatea dvs.';

  @override
  String get homeCareIndex => 'Indicele de grijă';

  @override
  String homePlanOkOf(int ok, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total de puncte',
      few: '$total puncte',
      one: '$total punct',
    );
    return '$ok din $_temp0 ale planului în regulă';
  }

  @override
  String get homeOpenPlan => 'Deschide planul';

  @override
  String get homeAttention => 'Necesită atenție';

  @override
  String get homeSeeAll => 'Toate';

  @override
  String get homeNextDose => 'Următoarea administrare';

  @override
  String homeDoseToday(String time) {
    return 'Astăzi la $time';
  }

  @override
  String homeDoseTomorrow(String time) {
    return 'Mâine la $time';
  }

  @override
  String get commonCancel => 'Anulează';

  @override
  String get commonBack => 'Înapoi';

  @override
  String visitsPerYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'de vizite pe an',
      few: 'vizite pe an',
      one: 'vizită pe an',
    );
    return '$_temp0';
  }

  @override
  String get visitsWithDocuments => 'cu documente';

  @override
  String visitsAttachments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de fișiere',
      few: '$count fișiere',
      one: '$count fișier',
    );
    return '$_temp0';
  }

  @override
  String get visitsEmpty => 'Încă nu sunt vizite';

  @override
  String get visitsAdd => 'Adaugă vizită';

  @override
  String get visitEdit => 'Vizită';

  @override
  String get visitFieldSpecialty => 'Specialitate';

  @override
  String get visitOtherSpecialist => 'Alt specialist';

  @override
  String get visitFieldSpecialtyName => 'Ce specialist';

  @override
  String get visitFieldDoctor => 'Medic';

  @override
  String get visitFieldDoctorHint => 'De exemplu, E. Munteanu';

  @override
  String get visitFieldDate => 'Data';

  @override
  String get visitFieldClinic => 'Clinica';

  @override
  String get visitFieldConclusion => 'Concluzia medicului';

  @override
  String get visitNextCheckup => 'Următorul control conform planului';

  @override
  String visitNextCheckupIn(int months, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months de luni',
      few: '$months luni',
      one: '$months lună',
    );
    return 'Peste $_temp0 · $date';
  }

  @override
  String get visitSave => 'Salvează vizita';

  @override
  String get visitDelete => 'Șterge vizita';

  @override
  String get visitDeleteConfirm =>
      'Ștergeți această vizită? Planul controalelor va fi recalculat.';

  @override
  String get visitDeleteAction => 'Șterge';

  @override
  String get visitNotFound => 'Vizita nu a fost găsită';

  @override
  String get labsSubtitle => 'Dinamica indicatorilor dvs.';

  @override
  String get labsScanPrompt => 'Fotografiați buletinul de analize';

  @override
  String get labsScan => 'Scanează';

  @override
  String get labsIndicators => 'Indicatori';

  @override
  String get labsLatestReport => 'Ultimul buletin';

  @override
  String labsReportMeta(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de indicatori',
      few: '$count indicatori',
      one: '$count indicator',
    );
    return '$date · $_temp0';
  }

  @override
  String labsOutOfRange(int count) {
    return '$count în afara normei';
  }

  @override
  String get labsAllNormal => 'Totul în normă';

  @override
  String get labsEmpty =>
      'Încă nu sunt rezultate. Scanați un buletin sau adăugați o valoare pe ecranul indicatorului.';

  @override
  String get rangeNormal => 'În regulă';

  @override
  String get rangeLow => 'Sub normă';

  @override
  String get rangeHigh => 'Peste normă';

  @override
  String rangeBoth(String low, String high) {
    return 'norma $low–$high';
  }

  @override
  String rangeUpTo(String high) {
    return 'norma până la $high';
  }

  @override
  String rangeFrom(String low) {
    return 'norma de la $low';
  }

  @override
  String indicatorLatest(String date) {
    return 'Ultima · $date';
  }

  @override
  String get indicatorPeriod => 'Perioada';

  @override
  String get labPeriod3m => '3 luni';

  @override
  String get labPeriod6m => '6 luni';

  @override
  String get labPeriodYear => 'An';

  @override
  String get labPeriodAll => 'Tot';

  @override
  String get indicatorNoData => 'Nu sunt valori pentru această perioadă';

  @override
  String get indicatorHintLow =>
      'Valoarea este sub referință. Arătați dinamica medicului: nu este un diagnostic, ci un motiv de discuție.';

  @override
  String get indicatorHintHigh =>
      'Valoarea este peste referință. Arătați dinamica medicului: nu este un diagnostic, ci un motiv de discuție.';

  @override
  String get indicatorAddValue => 'Adaugă valoare';

  @override
  String indicatorFieldValue(String unit) {
    return 'Valoare, $unit';
  }

  @override
  String get indicatorFieldDate => 'Data analizei';

  @override
  String indicatorChartLabel(
    String name,
    String first,
    String last,
    String unit,
  ) {
    return 'Grafic: $name, de la $first la $last $unit';
  }

  @override
  String get indicatorNotFound => 'Indicatorul nu a fost găsit';

  @override
  String get validationNumber => 'Introduceți un număr mai mare decât zero';

  @override
  String get onboardingTitle => 'Sănătatea sub control';

  @override
  String get onboardingBody =>
      'Mementouri pentru controale, analize cu grafice și medicamente: totul într-o singură aplicație, iar datele sunt protejate.';

  @override
  String get onboardingStart => 'Începe';

  @override
  String get onboardingHaveAccount => 'Am deja un cont';

  @override
  String get onboardingCardBlood => 'Analiza sângelui';

  @override
  String get onboardingCardBloodStatus => 'În regulă';

  @override
  String get onboardingCardD3 => 'Vitamina D3';

  @override
  String get onboardingCardD3Time => 'Astăzi, 09:00';

  @override
  String get onboardingCardDentist => 'Stomatolog';

  @override
  String get onboardingCardDentistStatus => 'Peste 2 săptămâni';

  @override
  String get loginTitle => 'Bine ați revenit';

  @override
  String get loginSubtitle => 'Conectați-vă pentru a vedea planul de controale';

  @override
  String get signUpTitle => 'Creați un cont';

  @override
  String get signUpSubtitle =>
      'Contul este necesar pentru a păstra datele în siguranță';

  @override
  String get authName => 'Nume';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Parolă';

  @override
  String get authShowPassword => 'Arată parola';

  @override
  String get authHidePassword => 'Ascunde parola';

  @override
  String get authSignIn => 'Conectare';

  @override
  String get authSignUp => 'Creează cont';

  @override
  String get authNoAccount => 'Nu aveți cont?';

  @override
  String get authCreate => 'Creați';

  @override
  String get authHaveAccount => 'Aveți deja cont?';

  @override
  String get authToSignIn => 'Conectare';

  @override
  String get authForgot => 'Ați uitat parola?';

  @override
  String get authResetTitle => 'Resetarea parolei';

  @override
  String get authResetBody =>
      'Vom trimite un link de resetare la acest e-mail.';

  @override
  String get authResetSend => 'Trimite';

  @override
  String get authResetSent => 'E-mailul a fost trimis, verificați poșta';

  @override
  String get authErrorInvalidCredentials => 'E-mail sau parolă greșită';

  @override
  String get authErrorEmailTaken => 'Există deja un cont cu acest e-mail';

  @override
  String get authErrorUnknown => 'Nu a reușit, încercați din nou';

  @override
  String get errorNetwork =>
      'Nu există conexiune cu serverul. Verificați internetul și încercați din nou';

  @override
  String get validationEmail => 'Introduceți un e-mail valid';

  @override
  String validationPasswordShort(int min) {
    return 'Cel puțin $min caractere';
  }

  @override
  String get authSignOut => 'Ieșire';

  @override
  String get visitAttach => 'Atașați concluzia sau o imagine';

  @override
  String get attachCamera => 'Fotografiați';

  @override
  String get attachGallery => 'Alegeți o fotografie';

  @override
  String get attachPdf => 'Alegeți un PDF';

  @override
  String attachRemove(String name) {
    return 'Eliminați fișierul $name';
  }

  @override
  String attachPending(String size) {
    return 'Se va încărca la salvare · $size';
  }

  @override
  String attachSizeKb(int kb) {
    return '$kb KB';
  }

  @override
  String attachSizeMb(String mb) {
    return '$mb MB';
  }

  @override
  String get attachUnsupported =>
      'Puteți atașa fotografii (JPG, PNG, HEIC) sau PDF';

  @override
  String attachTooLarge(int mb) {
    return 'Fișierul depășește $mb MB';
  }

  @override
  String attachTooMany(int count) {
    return 'La o vizită se pot atașa cel mult $count fișiere';
  }

  @override
  String get attachPickError =>
      'Fișierul nu a putut fi ales. Verificați accesul la cameră și fotografii';

  @override
  String get attachNotSaved =>
      'Vizita a fost salvată, dar unele fișiere nu s-au încărcat. Deschideți vizita și atașați-le din nou';

  @override
  String get attachOpenError => 'Fișierul nu a putut fi deschis';

  @override
  String get attachNotFound => 'Fișierul nu a fost găsit în stocare';

  @override
  String get profilePersonalData => 'Date personale';

  @override
  String get profileLanguage => 'Limba';

  @override
  String get languageRu => 'Русский';

  @override
  String get languageRo => 'Română';

  @override
  String get profileBiometric => 'Autentificare cu amprenta';

  @override
  String get profileBiometricUnavailable =>
      'Indisponibil: pe dispozitiv nu este configurată amprenta sau fața';

  @override
  String get profileNotifications => 'Notificări';

  @override
  String get profileNotificationsHint =>
      'Mementouri despre medicamente și controale';

  @override
  String get profileSignOutConfirm => 'Ieșiți din cont?';

  @override
  String get personalDataSave => 'Salvează';

  @override
  String get biometricReason =>
      'Confirmați că sunteți dvs. pentru a deschide aplicația';

  @override
  String get biometricEnableReason =>
      'Confirmați pentru a activa autentificarea cu amprenta';

  @override
  String get biometricFailed => 'Confirmarea a eșuat. Încercați din nou';

  @override
  String get lockTitle => 'Datele sunt protejate';

  @override
  String get lockBody => 'Atingeți senzorul cu degetul pentru a continua';

  @override
  String get lockUnlock => 'Deblochează';

  @override
  String get lockSignOut => 'Ieșiți și conectați-vă cu parola';

  @override
  String get reminderChannelName => 'Mementouri';

  @override
  String get reminderChannelDescription =>
      'Administrarea medicamentelor și termenele controalelor';

  @override
  String reminderDoseTitle(String name, String dosage) {
    return '$name · $dosage';
  }

  @override
  String reminderDoseBody(String time) {
    return 'Ora administrării $time';
  }

  @override
  String reminderCheckupSoon(String title) {
    return 'Peste o lună vine termenul: $title';
  }

  @override
  String reminderCheckupDue(String title) {
    return 'A venit termenul controlului: $title';
  }

  @override
  String reminderCheckupOverdue(String title) {
    return 'Termenul controlului a trecut: $title';
  }

  @override
  String get reminderCheckupBody =>
      'Deschideți planul de controale pentru detalii';

  @override
  String get visitRemindNext => 'Amintește despre vizita repetată';

  @override
  String get notificationsPermissionDenied =>
      'Permiteți notificările pentru aplicație în setările telefonului';

  @override
  String get profileNotificationsBlocked => 'Interzise în setările telefonului';

  @override
  String get summaryHeading => 'REZUMAT MEDICAL';

  @override
  String get summaryPdfTitle => 'Rezumat medical';

  @override
  String summaryGenerated(String date) {
    return 'Generat la $date';
  }

  @override
  String get summaryNoName => 'Pacient';

  @override
  String get summaryIncludeLabs => 'Rezultatele analizelor';

  @override
  String get summaryIncludeMeds => 'Medicamente';

  @override
  String get summaryIncludeVisits => 'Jurnalul vizitelor';

  @override
  String get summarySharePdf => 'Partajează PDF';

  @override
  String get summaryShowQr => 'Arată QR';

  @override
  String summaryChecks(int ok, int total) {
    return 'Controale: $ok din $total în regulă';
  }

  @override
  String summaryMedsLine(String names) {
    return 'Medicamente: $names';
  }

  @override
  String summaryLabLine(String name, String value, String unit) {
    return '$name: $value $unit';
  }

  @override
  String get summaryTrendUp => '↑ în 6 luni';

  @override
  String get summaryTrendDown => '↓ în 6 luni';

  @override
  String get summaryQrTitle => 'Arătați codul QR medicului';

  @override
  String summaryQrBody(String time) {
    return 'Linkul deschide rezumatul PDF. Linkul este valabil până la $time.';
  }

  @override
  String get summaryQrRevoke => 'Revocă linkul';

  @override
  String get summaryQrRevoked => 'Linkul a fost revocat';

  @override
  String get summaryQrUnavailable =>
      'Linkul este disponibil doar cu Supabase conectat';

  @override
  String get summaryError => 'Nu s-a putut pregăti rezumatul';

  @override
  String get summaryLabsSection => 'Rezultatele analizelor';

  @override
  String get summaryMedsSection => 'Medicamente';

  @override
  String get summaryPlanSection => 'Planul controalelor preventive';

  @override
  String get summaryVisitsSection => 'Jurnalul vizitelor';

  @override
  String get summaryColIndicator => 'Indicator';

  @override
  String get summaryColValue => 'Valoare';

  @override
  String get summaryColRef => 'Referință';

  @override
  String get summaryColDate => 'Data';

  @override
  String get summaryColStatus => 'Marcaj';

  @override
  String get summaryColTrend => 'În 6 luni';

  @override
  String get summaryColMed => 'Medicament';

  @override
  String get summaryColDosage => 'Doză';

  @override
  String get summaryColTimes => 'Ora administrării';

  @override
  String get summaryColCourse => 'Cură';

  @override
  String get summaryColCheckup => 'Control';

  @override
  String get summaryColLastVisit => 'Ultima vizită';

  @override
  String get summaryColNextDue => 'Termen';

  @override
  String get summaryTrendUpShort => '↑ creștere';

  @override
  String get summaryTrendDownShort => '↓ scădere';

  @override
  String get summaryTrendStable => 'fără schimbări';

  @override
  String summaryCourseDay(int day, int total) {
    return 'ziua $day din $total';
  }

  @override
  String get summaryPermanent => 'permanent';

  @override
  String get summaryEmptySection => 'Nu există date';

  @override
  String get summaryDisclaimer =>
      'Rezumatul este generat de aplicație pe baza datelor introduse de utilizator. Nu reprezintă o concluzie medicală.';

  @override
  String summaryPage(int page, int total) {
    return 'Pag. $page din $total';
  }
}
