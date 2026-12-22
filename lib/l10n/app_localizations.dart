import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ro'),
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'Здоровье'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get navHome;

  /// No description provided for @navPlan.
  ///
  /// In ru, this message translates to:
  /// **'План'**
  String get navPlan;

  /// No description provided for @navLabs.
  ///
  /// In ru, this message translates to:
  /// **'Анализы'**
  String get navLabs;

  /// No description provided for @navMeds.
  ///
  /// In ru, this message translates to:
  /// **'Лекарства'**
  String get navMeds;

  /// No description provided for @navProfile.
  ///
  /// In ru, this message translates to:
  /// **'Профиль'**
  String get navProfile;

  /// No description provided for @screenOnboarding.
  ///
  /// In ru, this message translates to:
  /// **'Приветствие'**
  String get screenOnboarding;

  /// No description provided for @screenLogin.
  ///
  /// In ru, this message translates to:
  /// **'Вход'**
  String get screenLogin;

  /// No description provided for @screenHome.
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get screenHome;

  /// No description provided for @screenPlan.
  ///
  /// In ru, this message translates to:
  /// **'План осмотров'**
  String get screenPlan;

  /// No description provided for @screenVisits.
  ///
  /// In ru, this message translates to:
  /// **'Журнал визитов'**
  String get screenVisits;

  /// No description provided for @screenNewVisit.
  ///
  /// In ru, this message translates to:
  /// **'Новый визит'**
  String get screenNewVisit;

  /// No description provided for @screenLabs.
  ///
  /// In ru, this message translates to:
  /// **'Анализы'**
  String get screenLabs;

  /// No description provided for @screenIndicator.
  ///
  /// In ru, this message translates to:
  /// **'Динамика показателя'**
  String get screenIndicator;

  /// No description provided for @screenScan.
  ///
  /// In ru, this message translates to:
  /// **'Сканирование бланка'**
  String get screenScan;

  /// No description provided for @screenReview.
  ///
  /// In ru, this message translates to:
  /// **'Проверка данных'**
  String get screenReview;

  /// No description provided for @screenMeds.
  ///
  /// In ru, this message translates to:
  /// **'Лекарства'**
  String get screenMeds;

  /// No description provided for @screenSummary.
  ///
  /// In ru, this message translates to:
  /// **'Сводка для врача'**
  String get screenSummary;

  /// No description provided for @screenProfile.
  ///
  /// In ru, this message translates to:
  /// **'Профиль и данные'**
  String get screenProfile;

  /// No description provided for @placeholderInProgress.
  ///
  /// In ru, this message translates to:
  /// **'Экран в разработке'**
  String get placeholderInProgress;

  /// No description provided for @commonRetry.
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get commonRetry;

  /// No description provided for @commonLoadError.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось загрузить данные'**
  String get commonLoadError;

  /// No description provided for @statusOk.
  ///
  /// In ru, this message translates to:
  /// **'В порядке'**
  String get statusOk;

  /// No description provided for @statusSoon.
  ///
  /// In ru, this message translates to:
  /// **'Скоро'**
  String get statusSoon;

  /// No description provided for @statusOverdue.
  ///
  /// In ru, this message translates to:
  /// **'Просрочено'**
  String get statusOverdue;

  /// No description provided for @planFilterAll.
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get planFilterAll;

  /// No description provided for @planEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Нет пунктов с таким статусом'**
  String get planEmpty;

  /// No description provided for @planOkOf.
  ///
  /// In ru, this message translates to:
  /// **'{ok} из {total, plural, one{{total} пункта} other{{total} пунктов}} в порядке'**
  String planOkOf(int ok, int total);

  /// No description provided for @careIndexSemantics.
  ///
  /// In ru, this message translates to:
  /// **'Индекс заботы: {percent, plural, one{{percent} процент} few{{percent} процента} other{{percent} процентов}}'**
  String careIndexSemantics(int percent);

  /// No description provided for @planNoVisits.
  ///
  /// In ru, this message translates to:
  /// **'Визитов ещё не было'**
  String get planNoVisits;

  /// No description provided for @planLastVisitMonthsAgo.
  ///
  /// In ru, this message translates to:
  /// **'Был {months, plural, =0{в этом месяце} one{{months} месяц назад} few{{months} месяца назад} other{{months} месяцев назад}}'**
  String planLastVisitMonthsAgo(int months);

  /// No description provided for @planDueToday.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня'**
  String get planDueToday;

  /// No description provided for @planDueInDays.
  ///
  /// In ru, this message translates to:
  /// **'Через {days, plural, one{{days} день} few{{days} дня} other{{days} дней}}'**
  String planDueInDays(int days);

  /// No description provided for @planDueInWeeks.
  ///
  /// In ru, this message translates to:
  /// **'Через {weeks, plural, one{{weeks} неделю} few{{weeks} недели} other{{weeks} недель}}'**
  String planDueInWeeks(int weeks);

  /// No description provided for @planEveryYear.
  ///
  /// In ru, this message translates to:
  /// **'раз в год'**
  String get planEveryYear;

  /// No description provided for @planEveryHalfYear.
  ///
  /// In ru, this message translates to:
  /// **'раз в полгода'**
  String get planEveryHalfYear;

  /// No description provided for @planEveryMonths.
  ///
  /// In ru, this message translates to:
  /// **'раз в {months, plural, one{{months} месяц} few{{months} месяца} other{{months} месяцев}}'**
  String planEveryMonths(int months);

  /// month: m1..m12, year: four-digit year
  ///
  /// In ru, this message translates to:
  /// **'Следующий {month, select, m1{в январе} m2{в феврале} m3{в марте} m4{в апреле} m5{в мае} m6{в июне} m7{в июле} m8{в августе} m9{в сентябре} m10{в октябре} m11{в ноябре} m12{в декабре} other{}} {year}'**
  String planNextIn(String month, String year);

  /// No description provided for @commonSave.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get commonSave;

  /// No description provided for @commonSaveError.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить изменения'**
  String get commonSaveError;

  /// No description provided for @validationRequired.
  ///
  /// In ru, this message translates to:
  /// **'Обязательное поле'**
  String get validationRequired;

  /// No description provided for @validationPositiveNumber.
  ///
  /// In ru, this message translates to:
  /// **'Введите целое число больше нуля'**
  String get validationPositiveNumber;

  /// No description provided for @medsTakenToday.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня принято {taken} из {total}'**
  String medsTakenToday(int taken, int total);

  /// No description provided for @medsToday.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня'**
  String get medsToday;

  /// No description provided for @medsCourses.
  ///
  /// In ru, this message translates to:
  /// **'Курсы'**
  String get medsCourses;

  /// No description provided for @medsNoDoses.
  ///
  /// In ru, this message translates to:
  /// **'На этот день приёмов нет'**
  String get medsNoDoses;

  /// No description provided for @medsMark.
  ///
  /// In ru, this message translates to:
  /// **'Отметить'**
  String get medsMark;

  /// No description provided for @medsTakenUndo.
  ///
  /// In ru, this message translates to:
  /// **'Принято. Нажмите, чтобы снять отметку'**
  String get medsTakenUndo;

  /// No description provided for @medsCourseDays.
  ///
  /// In ru, this message translates to:
  /// **'{days, plural, one{{days} день} few{{days} дня} other{{days} дней}}'**
  String medsCourseDays(int days);

  /// No description provided for @medsDaysLeft.
  ///
  /// In ru, this message translates to:
  /// **'{days, plural, =0{Курс завершён} one{Остался {days} день} few{Осталось {days} дня} other{Осталось {days} дней}}'**
  String medsDaysLeft(int days);

  /// No description provided for @medsCourseProgressSemantics.
  ///
  /// In ru, this message translates to:
  /// **'Курс пройден: {percent} %'**
  String medsCourseProgressSemantics(int percent);

  /// No description provided for @medsAdd.
  ///
  /// In ru, this message translates to:
  /// **'Добавить лекарство'**
  String get medsAdd;

  /// No description provided for @medsFieldName.
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get medsFieldName;

  /// No description provided for @medsFieldDosage.
  ///
  /// In ru, this message translates to:
  /// **'Дозировка'**
  String get medsFieldDosage;

  /// No description provided for @medsFieldDosageHint.
  ///
  /// In ru, this message translates to:
  /// **'Например, 1 таблетка'**
  String get medsFieldDosageHint;

  /// No description provided for @medsFieldInstruction.
  ///
  /// In ru, this message translates to:
  /// **'Указание'**
  String get medsFieldInstruction;

  /// No description provided for @medsFieldInstructionHint.
  ///
  /// In ru, this message translates to:
  /// **'Например, после еды'**
  String get medsFieldInstructionHint;

  /// No description provided for @medsFieldTimes.
  ///
  /// In ru, this message translates to:
  /// **'Время приёма'**
  String get medsFieldTimes;

  /// No description provided for @medsAddTime.
  ///
  /// In ru, this message translates to:
  /// **'Добавить время'**
  String get medsAddTime;

  /// No description provided for @medsRemoveTime.
  ///
  /// In ru, this message translates to:
  /// **'Удалить время {time}'**
  String medsRemoveTime(String time);

  /// No description provided for @medsTimesRequired.
  ///
  /// In ru, this message translates to:
  /// **'Добавьте хотя бы одно время приёма'**
  String get medsTimesRequired;

  /// No description provided for @medsFieldStart.
  ///
  /// In ru, this message translates to:
  /// **'Дата начала'**
  String get medsFieldStart;

  /// No description provided for @medsFieldDuration.
  ///
  /// In ru, this message translates to:
  /// **'Длительность курса, дней'**
  String get medsFieldDuration;

  /// No description provided for @medsDurationHint.
  ///
  /// In ru, this message translates to:
  /// **'Оставьте пустым для постоянного приёма'**
  String get medsDurationHint;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In ru, this message translates to:
  /// **'Доброе утро'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingDay.
  ///
  /// In ru, this message translates to:
  /// **'Добрый день'**
  String get homeGreetingDay;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In ru, this message translates to:
  /// **'Добрый вечер'**
  String get homeGreetingEvening;

  /// No description provided for @homeGreetingNight.
  ///
  /// In ru, this message translates to:
  /// **'Доброй ночи'**
  String get homeGreetingNight;

  /// No description provided for @homeTitle.
  ///
  /// In ru, this message translates to:
  /// **'Ваше здоровье'**
  String get homeTitle;

  /// No description provided for @homeCareIndex.
  ///
  /// In ru, this message translates to:
  /// **'Индекс заботы'**
  String get homeCareIndex;

  /// No description provided for @homePlanOkOf.
  ///
  /// In ru, this message translates to:
  /// **'{ok} из {total, plural, one{{total} пункта} other{{total} пунктов}} плана в порядке'**
  String homePlanOkOf(int ok, int total);

  /// No description provided for @homeOpenPlan.
  ///
  /// In ru, this message translates to:
  /// **'Открыть план'**
  String get homeOpenPlan;

  /// No description provided for @homeAttention.
  ///
  /// In ru, this message translates to:
  /// **'Требует внимания'**
  String get homeAttention;

  /// No description provided for @homeSeeAll.
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get homeSeeAll;

  /// No description provided for @homeNextDose.
  ///
  /// In ru, this message translates to:
  /// **'Следующий приём'**
  String get homeNextDose;

  /// No description provided for @homeDoseToday.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня в {time}'**
  String homeDoseToday(String time);

  /// No description provided for @homeDoseTomorrow.
  ///
  /// In ru, this message translates to:
  /// **'Завтра в {time}'**
  String homeDoseTomorrow(String time);

  /// No description provided for @commonCancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get commonCancel;

  /// No description provided for @commonBack.
  ///
  /// In ru, this message translates to:
  /// **'Назад'**
  String get commonBack;

  /// No description provided for @visitsPerYear.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{визит за год} few{визита за год} other{визитов за год}}'**
  String visitsPerYear(int count);

  /// No description provided for @visitsWithDocuments.
  ///
  /// In ru, this message translates to:
  /// **'с документами'**
  String get visitsWithDocuments;

  /// No description provided for @visitsAttachments.
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} файл} few{{count} файла} other{{count} файлов}}'**
  String visitsAttachments(int count);

  /// No description provided for @visitsEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Визитов пока нет'**
  String get visitsEmpty;

  /// No description provided for @visitsAdd.
  ///
  /// In ru, this message translates to:
  /// **'Добавить визит'**
  String get visitsAdd;

  /// No description provided for @visitEdit.
  ///
  /// In ru, this message translates to:
  /// **'Визит'**
  String get visitEdit;

  /// No description provided for @visitFieldSpecialty.
  ///
  /// In ru, this message translates to:
  /// **'Специальность'**
  String get visitFieldSpecialty;

  /// No description provided for @visitOtherSpecialist.
  ///
  /// In ru, this message translates to:
  /// **'Другой специалист'**
  String get visitOtherSpecialist;

  /// No description provided for @visitFieldSpecialtyName.
  ///
  /// In ru, this message translates to:
  /// **'Какой специалист'**
  String get visitFieldSpecialtyName;

  /// No description provided for @visitFieldDoctor.
  ///
  /// In ru, this message translates to:
  /// **'Врач'**
  String get visitFieldDoctor;

  /// No description provided for @visitFieldDoctorHint.
  ///
  /// In ru, this message translates to:
  /// **'Например, Е. Мунтяну'**
  String get visitFieldDoctorHint;

  /// No description provided for @visitFieldDate.
  ///
  /// In ru, this message translates to:
  /// **'Дата'**
  String get visitFieldDate;

  /// No description provided for @visitFieldClinic.
  ///
  /// In ru, this message translates to:
  /// **'Клиника'**
  String get visitFieldClinic;

  /// No description provided for @visitFieldConclusion.
  ///
  /// In ru, this message translates to:
  /// **'Заключение врача'**
  String get visitFieldConclusion;

  /// No description provided for @visitNextCheckup.
  ///
  /// In ru, this message translates to:
  /// **'Следующий осмотр по плану'**
  String get visitNextCheckup;

  /// No description provided for @visitNextCheckupIn.
  ///
  /// In ru, this message translates to:
  /// **'Через {months, plural, one{{months} месяц} few{{months} месяца} other{{months} месяцев}} · {date}'**
  String visitNextCheckupIn(int months, String date);

  /// No description provided for @visitSave.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить визит'**
  String get visitSave;

  /// No description provided for @visitDelete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить визит'**
  String get visitDelete;

  /// No description provided for @visitDeleteConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Удалить этот визит? План осмотров будет пересчитан.'**
  String get visitDeleteConfirm;

  /// No description provided for @visitDeleteAction.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get visitDeleteAction;

  /// No description provided for @visitNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Визит не найден'**
  String get visitNotFound;

  /// No description provided for @labsSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Динамика ваших показателей'**
  String get labsSubtitle;

  /// No description provided for @labsScanPrompt.
  ///
  /// In ru, this message translates to:
  /// **'Сфотографируйте бланк анализов'**
  String get labsScanPrompt;

  /// No description provided for @labsScan.
  ///
  /// In ru, this message translates to:
  /// **'Сканировать'**
  String get labsScan;

  /// No description provided for @labsIndicators.
  ///
  /// In ru, this message translates to:
  /// **'Показатели'**
  String get labsIndicators;

  /// No description provided for @labsLatestReport.
  ///
  /// In ru, this message translates to:
  /// **'Последний бланк'**
  String get labsLatestReport;

  /// No description provided for @labsReportMeta.
  ///
  /// In ru, this message translates to:
  /// **'{date} · {count, plural, one{{count} показатель} few{{count} показателя} other{{count} показателей}}'**
  String labsReportMeta(String date, int count);

  /// No description provided for @labsOutOfRange.
  ///
  /// In ru, this message translates to:
  /// **'{count} вне нормы'**
  String labsOutOfRange(int count);

  /// No description provided for @labsAllNormal.
  ///
  /// In ru, this message translates to:
  /// **'Всё в норме'**
  String get labsAllNormal;

  /// No description provided for @labsEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Результатов пока нет. Отсканируйте бланк или добавьте значение на экране показателя.'**
  String get labsEmpty;

  /// No description provided for @rangeNormal.
  ///
  /// In ru, this message translates to:
  /// **'В порядке'**
  String get rangeNormal;

  /// No description provided for @rangeLow.
  ///
  /// In ru, this message translates to:
  /// **'Ниже нормы'**
  String get rangeLow;

  /// No description provided for @rangeHigh.
  ///
  /// In ru, this message translates to:
  /// **'Выше нормы'**
  String get rangeHigh;

  /// No description provided for @rangeBoth.
  ///
  /// In ru, this message translates to:
  /// **'норма {low}–{high}'**
  String rangeBoth(String low, String high);

  /// No description provided for @rangeUpTo.
  ///
  /// In ru, this message translates to:
  /// **'норма до {high}'**
  String rangeUpTo(String high);

  /// No description provided for @rangeFrom.
  ///
  /// In ru, this message translates to:
  /// **'норма от {low}'**
  String rangeFrom(String low);

  /// No description provided for @indicatorLatest.
  ///
  /// In ru, this message translates to:
  /// **'Последнее · {date}'**
  String indicatorLatest(String date);

  /// No description provided for @indicatorPeriod.
  ///
  /// In ru, this message translates to:
  /// **'Период'**
  String get indicatorPeriod;

  /// No description provided for @labPeriod3m.
  ///
  /// In ru, this message translates to:
  /// **'3 мес'**
  String get labPeriod3m;

  /// No description provided for @labPeriod6m.
  ///
  /// In ru, this message translates to:
  /// **'6 мес'**
  String get labPeriod6m;

  /// No description provided for @labPeriodYear.
  ///
  /// In ru, this message translates to:
  /// **'Год'**
  String get labPeriodYear;

  /// No description provided for @labPeriodAll.
  ///
  /// In ru, this message translates to:
  /// **'Всё'**
  String get labPeriodAll;

  /// No description provided for @indicatorNoData.
  ///
  /// In ru, this message translates to:
  /// **'За этот период значений нет'**
  String get indicatorNoData;

  /// No description provided for @indicatorHintLow.
  ///
  /// In ru, this message translates to:
  /// **'Значение ниже референса. Покажите динамику врачу: это не диагноз, а повод обсудить.'**
  String get indicatorHintLow;

  /// No description provided for @indicatorHintHigh.
  ///
  /// In ru, this message translates to:
  /// **'Значение выше референса. Покажите динамику врачу: это не диагноз, а повод обсудить.'**
  String get indicatorHintHigh;

  /// No description provided for @indicatorAddValue.
  ///
  /// In ru, this message translates to:
  /// **'Добавить значение'**
  String get indicatorAddValue;

  /// No description provided for @indicatorFieldValue.
  ///
  /// In ru, this message translates to:
  /// **'Значение, {unit}'**
  String indicatorFieldValue(String unit);

  /// No description provided for @indicatorFieldDate.
  ///
  /// In ru, this message translates to:
  /// **'Дата анализа'**
  String get indicatorFieldDate;

  /// No description provided for @indicatorChartLabel.
  ///
  /// In ru, this message translates to:
  /// **'График: {name}, от {first} до {last} {unit}'**
  String indicatorChartLabel(
    String name,
    String first,
    String last,
    String unit,
  );

  /// No description provided for @indicatorNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Показатель не найден'**
  String get indicatorNotFound;

  /// No description provided for @validationNumber.
  ///
  /// In ru, this message translates to:
  /// **'Введите число больше нуля'**
  String get validationNumber;

  /// No description provided for @onboardingTitle.
  ///
  /// In ru, this message translates to:
  /// **'Здоровье под контролем'**
  String get onboardingTitle;

  /// No description provided for @onboardingBody.
  ///
  /// In ru, this message translates to:
  /// **'Напоминания об осмотрах, анализы с графиками и лекарства: всё в одном приложении, а данные защищены.'**
  String get onboardingBody;

  /// No description provided for @onboardingStart.
  ///
  /// In ru, this message translates to:
  /// **'Начать'**
  String get onboardingStart;

  /// No description provided for @onboardingHaveAccount.
  ///
  /// In ru, this message translates to:
  /// **'У меня уже есть аккаунт'**
  String get onboardingHaveAccount;

  /// No description provided for @onboardingCardBlood.
  ///
  /// In ru, this message translates to:
  /// **'Анализ крови'**
  String get onboardingCardBlood;

  /// No description provided for @onboardingCardBloodStatus.
  ///
  /// In ru, this message translates to:
  /// **'В порядке'**
  String get onboardingCardBloodStatus;

  /// No description provided for @onboardingCardD3.
  ///
  /// In ru, this message translates to:
  /// **'Витамин D3'**
  String get onboardingCardD3;

  /// No description provided for @onboardingCardD3Time.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня, 09:00'**
  String get onboardingCardD3Time;

  /// No description provided for @onboardingCardDentist.
  ///
  /// In ru, this message translates to:
  /// **'Стоматолог'**
  String get onboardingCardDentist;

  /// No description provided for @onboardingCardDentistStatus.
  ///
  /// In ru, this message translates to:
  /// **'Через 2 недели'**
  String get onboardingCardDentistStatus;

  /// No description provided for @loginTitle.
  ///
  /// In ru, this message translates to:
  /// **'С возвращением'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Войдите, чтобы увидеть свой план осмотров'**
  String get loginSubtitle;

  /// No description provided for @signUpTitle.
  ///
  /// In ru, this message translates to:
  /// **'Создать аккаунт'**
  String get signUpTitle;

  /// No description provided for @signUpSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Аккаунт нужен, чтобы данные хранились защищённо'**
  String get signUpSubtitle;

  /// No description provided for @authName.
  ///
  /// In ru, this message translates to:
  /// **'Имя'**
  String get authName;

  /// No description provided for @authEmail.
  ///
  /// In ru, this message translates to:
  /// **'Эл. почта'**
  String get authEmail;

  /// No description provided for @authPassword.
  ///
  /// In ru, this message translates to:
  /// **'Пароль'**
  String get authPassword;

  /// No description provided for @authShowPassword.
  ///
  /// In ru, this message translates to:
  /// **'Показать пароль'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In ru, this message translates to:
  /// **'Скрыть пароль'**
  String get authHidePassword;

  /// No description provided for @authSignIn.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get authSignIn;

  /// No description provided for @authSignUp.
  ///
  /// In ru, this message translates to:
  /// **'Создать аккаунт'**
  String get authSignUp;

  /// No description provided for @authNoAccount.
  ///
  /// In ru, this message translates to:
  /// **'Нет аккаунта?'**
  String get authNoAccount;

  /// No description provided for @authCreate.
  ///
  /// In ru, this message translates to:
  /// **'Создать'**
  String get authCreate;

  /// No description provided for @authHaveAccount.
  ///
  /// In ru, this message translates to:
  /// **'Уже есть аккаунт?'**
  String get authHaveAccount;

  /// No description provided for @authToSignIn.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get authToSignIn;

  /// No description provided for @authForgot.
  ///
  /// In ru, this message translates to:
  /// **'Забыли пароль?'**
  String get authForgot;

  /// No description provided for @authResetTitle.
  ///
  /// In ru, this message translates to:
  /// **'Сброс пароля'**
  String get authResetTitle;

  /// No description provided for @authResetBody.
  ///
  /// In ru, this message translates to:
  /// **'Отправим ссылку для сброса на эту почту.'**
  String get authResetBody;

  /// No description provided for @authResetSend.
  ///
  /// In ru, this message translates to:
  /// **'Отправить'**
  String get authResetSend;

  /// No description provided for @authResetSent.
  ///
  /// In ru, this message translates to:
  /// **'Письмо отправлено, проверьте почту'**
  String get authResetSent;

  /// No description provided for @authErrorInvalidCredentials.
  ///
  /// In ru, this message translates to:
  /// **'Неверная почта или пароль'**
  String get authErrorInvalidCredentials;

  /// No description provided for @authErrorEmailTaken.
  ///
  /// In ru, this message translates to:
  /// **'Аккаунт с этой почтой уже есть'**
  String get authErrorEmailTaken;

  /// No description provided for @authErrorUnknown.
  ///
  /// In ru, this message translates to:
  /// **'Не получилось, попробуйте ещё раз'**
  String get authErrorUnknown;

  /// No description provided for @errorNetwork.
  ///
  /// In ru, this message translates to:
  /// **'Нет связи с сервером. Проверьте интернет и попробуйте снова'**
  String get errorNetwork;

  /// No description provided for @validationEmail.
  ///
  /// In ru, this message translates to:
  /// **'Введите корректную почту'**
  String get validationEmail;

  /// No description provided for @validationPasswordShort.
  ///
  /// In ru, this message translates to:
  /// **'Не меньше {min} символов'**
  String validationPasswordShort(int min);

  /// No description provided for @authSignOut.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get authSignOut;

  /// No description provided for @visitAttach.
  ///
  /// In ru, this message translates to:
  /// **'Прикрепить заключение или снимок'**
  String get visitAttach;

  /// No description provided for @attachCamera.
  ///
  /// In ru, this message translates to:
  /// **'Сфотографировать'**
  String get attachCamera;

  /// No description provided for @attachGallery.
  ///
  /// In ru, this message translates to:
  /// **'Выбрать фото'**
  String get attachGallery;

  /// No description provided for @attachPdf.
  ///
  /// In ru, this message translates to:
  /// **'Выбрать PDF'**
  String get attachPdf;

  /// No description provided for @attachRemove.
  ///
  /// In ru, this message translates to:
  /// **'Убрать файл {name}'**
  String attachRemove(String name);

  /// No description provided for @attachPending.
  ///
  /// In ru, this message translates to:
  /// **'Загрузится при сохранении · {size}'**
  String attachPending(String size);

  /// No description provided for @attachSizeKb.
  ///
  /// In ru, this message translates to:
  /// **'{kb} КБ'**
  String attachSizeKb(int kb);

  /// No description provided for @attachSizeMb.
  ///
  /// In ru, this message translates to:
  /// **'{mb} МБ'**
  String attachSizeMb(String mb);

  /// No description provided for @attachUnsupported.
  ///
  /// In ru, this message translates to:
  /// **'Можно прикрепить фото (JPG, PNG, HEIC) или PDF'**
  String get attachUnsupported;

  /// No description provided for @attachTooLarge.
  ///
  /// In ru, this message translates to:
  /// **'Файл больше {mb} МБ'**
  String attachTooLarge(int mb);

  /// No description provided for @attachTooMany.
  ///
  /// In ru, this message translates to:
  /// **'К визиту можно прикрепить не больше {count} файлов'**
  String attachTooMany(int count);

  /// No description provided for @attachPickError.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось выбрать файл. Проверьте доступ к камере и фото'**
  String get attachPickError;

  /// No description provided for @attachNotSaved.
  ///
  /// In ru, this message translates to:
  /// **'Визит сохранён, но часть файлов не загрузилась. Откройте визит и прикрепите их снова'**
  String get attachNotSaved;

  /// No description provided for @attachOpenError.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть файл'**
  String get attachOpenError;

  /// No description provided for @attachNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Файл не найден в хранилище'**
  String get attachNotFound;

  /// No description provided for @profilePersonalData.
  ///
  /// In ru, this message translates to:
  /// **'Личные данные'**
  String get profilePersonalData;

  /// No description provided for @profileLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Язык'**
  String get profileLanguage;

  /// No description provided for @languageRu.
  ///
  /// In ru, this message translates to:
  /// **'Русский'**
  String get languageRu;

  /// No description provided for @languageRo.
  ///
  /// In ru, this message translates to:
  /// **'Română'**
  String get languageRo;

  /// No description provided for @profileBiometric.
  ///
  /// In ru, this message translates to:
  /// **'Вход по отпечатку'**
  String get profileBiometric;

  /// No description provided for @profileBiometricUnavailable.
  ///
  /// In ru, this message translates to:
  /// **'Недоступно: на устройстве не настроен отпечаток или лицо'**
  String get profileBiometricUnavailable;

  /// No description provided for @profileNotifications.
  ///
  /// In ru, this message translates to:
  /// **'Уведомления'**
  String get profileNotifications;

  /// No description provided for @profileNotificationsHint.
  ///
  /// In ru, this message translates to:
  /// **'Напоминания о лекарствах и осмотрах'**
  String get profileNotificationsHint;

  /// No description provided for @profileSignOutConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Выйти из аккаунта?'**
  String get profileSignOutConfirm;

  /// No description provided for @personalDataSave.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get personalDataSave;

  /// No description provided for @biometricReason.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердите, что это вы, чтобы открыть приложение'**
  String get biometricReason;

  /// No description provided for @biometricEnableReason.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердите, чтобы включить вход по отпечатку'**
  String get biometricEnableReason;

  /// No description provided for @biometricFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось подтвердить. Попробуйте ещё раз'**
  String get biometricFailed;

  /// No description provided for @lockTitle.
  ///
  /// In ru, this message translates to:
  /// **'Данные защищены'**
  String get lockTitle;

  /// No description provided for @lockBody.
  ///
  /// In ru, this message translates to:
  /// **'Приложите палец к сканеру, чтобы продолжить'**
  String get lockBody;

  /// No description provided for @lockUnlock.
  ///
  /// In ru, this message translates to:
  /// **'Разблокировать'**
  String get lockUnlock;

  /// No description provided for @lockSignOut.
  ///
  /// In ru, this message translates to:
  /// **'Выйти и войти по паролю'**
  String get lockSignOut;

  /// No description provided for @reminderChannelName.
  ///
  /// In ru, this message translates to:
  /// **'Напоминания'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In ru, this message translates to:
  /// **'Приёмы лекарств и сроки осмотров'**
  String get reminderChannelDescription;

  /// No description provided for @reminderDoseTitle.
  ///
  /// In ru, this message translates to:
  /// **'{name} · {dosage}'**
  String reminderDoseTitle(String name, String dosage);

  /// No description provided for @reminderDoseBody.
  ///
  /// In ru, this message translates to:
  /// **'Время приёма {time}'**
  String reminderDoseBody(String time);

  /// No description provided for @reminderCheckupSoon.
  ///
  /// In ru, this message translates to:
  /// **'Через месяц подходит срок: {title}'**
  String reminderCheckupSoon(String title);

  /// No description provided for @reminderCheckupDue.
  ///
  /// In ru, this message translates to:
  /// **'Подошёл срок осмотра: {title}'**
  String reminderCheckupDue(String title);

  /// No description provided for @reminderCheckupOverdue.
  ///
  /// In ru, this message translates to:
  /// **'Срок осмотра прошёл: {title}'**
  String reminderCheckupOverdue(String title);

  /// No description provided for @reminderCheckupBody.
  ///
  /// In ru, this message translates to:
  /// **'Откройте план осмотров, чтобы посмотреть подробности'**
  String get reminderCheckupBody;

  /// No description provided for @visitRemindNext.
  ///
  /// In ru, this message translates to:
  /// **'Напомнить о повторном визите'**
  String get visitRemindNext;

  /// No description provided for @notificationsPermissionDenied.
  ///
  /// In ru, this message translates to:
  /// **'Разрешите уведомления для приложения в настройках телефона'**
  String get notificationsPermissionDenied;

  /// No description provided for @profileNotificationsBlocked.
  ///
  /// In ru, this message translates to:
  /// **'Запрещены в настройках телефона'**
  String get profileNotificationsBlocked;

  /// No description provided for @summaryHeading.
  ///
  /// In ru, this message translates to:
  /// **'МЕДИЦИНСКАЯ СВОДКА'**
  String get summaryHeading;

  /// No description provided for @summaryPdfTitle.
  ///
  /// In ru, this message translates to:
  /// **'Медицинская сводка'**
  String get summaryPdfTitle;

  /// No description provided for @summaryGenerated.
  ///
  /// In ru, this message translates to:
  /// **'Сформирована {date}'**
  String summaryGenerated(String date);

  /// No description provided for @summaryNoName.
  ///
  /// In ru, this message translates to:
  /// **'Пациент'**
  String get summaryNoName;

  /// No description provided for @summaryIncludeLabs.
  ///
  /// In ru, this message translates to:
  /// **'Результаты анализов'**
  String get summaryIncludeLabs;

  /// No description provided for @summaryIncludeMeds.
  ///
  /// In ru, this message translates to:
  /// **'Лекарства'**
  String get summaryIncludeMeds;

  /// No description provided for @summaryIncludeVisits.
  ///
  /// In ru, this message translates to:
  /// **'Журнал визитов'**
  String get summaryIncludeVisits;

  /// No description provided for @summarySharePdf.
  ///
  /// In ru, this message translates to:
  /// **'Поделиться PDF'**
  String get summarySharePdf;

  /// No description provided for @summaryShowQr.
  ///
  /// In ru, this message translates to:
  /// **'Показать QR'**
  String get summaryShowQr;

  /// No description provided for @summaryChecks.
  ///
  /// In ru, this message translates to:
  /// **'Осмотры: {ok} из {total} в порядке'**
  String summaryChecks(int ok, int total);

  /// No description provided for @summaryMedsLine.
  ///
  /// In ru, this message translates to:
  /// **'Лекарства: {names}'**
  String summaryMedsLine(String names);

  /// No description provided for @summaryLabLine.
  ///
  /// In ru, this message translates to:
  /// **'{name}: {value} {unit}'**
  String summaryLabLine(String name, String value, String unit);

  /// No description provided for @summaryTrendUp.
  ///
  /// In ru, this message translates to:
  /// **'↑ за 6 мес'**
  String get summaryTrendUp;

  /// No description provided for @summaryTrendDown.
  ///
  /// In ru, this message translates to:
  /// **'↓ за 6 мес'**
  String get summaryTrendDown;

  /// No description provided for @summaryQrTitle.
  ///
  /// In ru, this message translates to:
  /// **'Покажите QR врачу'**
  String get summaryQrTitle;

  /// No description provided for @summaryQrBody.
  ///
  /// In ru, this message translates to:
  /// **'По ссылке откроется PDF-сводка. Ссылка действует до {time}.'**
  String summaryQrBody(String time);

  /// No description provided for @summaryQrRevoke.
  ///
  /// In ru, this message translates to:
  /// **'Отозвать ссылку'**
  String get summaryQrRevoke;

  /// No description provided for @summaryQrRevoked.
  ///
  /// In ru, this message translates to:
  /// **'Ссылка отозвана'**
  String get summaryQrRevoked;

  /// No description provided for @summaryQrUnavailable.
  ///
  /// In ru, this message translates to:
  /// **'Ссылка доступна только при подключённом Supabase'**
  String get summaryQrUnavailable;

  /// No description provided for @summaryError.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось подготовить сводку'**
  String get summaryError;

  /// No description provided for @summaryLabsSection.
  ///
  /// In ru, this message translates to:
  /// **'Результаты анализов'**
  String get summaryLabsSection;

  /// No description provided for @summaryMedsSection.
  ///
  /// In ru, this message translates to:
  /// **'Лекарства'**
  String get summaryMedsSection;

  /// No description provided for @summaryPlanSection.
  ///
  /// In ru, this message translates to:
  /// **'План профилактических осмотров'**
  String get summaryPlanSection;

  /// No description provided for @summaryVisitsSection.
  ///
  /// In ru, this message translates to:
  /// **'Журнал визитов'**
  String get summaryVisitsSection;

  /// No description provided for @summaryColIndicator.
  ///
  /// In ru, this message translates to:
  /// **'Показатель'**
  String get summaryColIndicator;

  /// No description provided for @summaryColValue.
  ///
  /// In ru, this message translates to:
  /// **'Значение'**
  String get summaryColValue;

  /// No description provided for @summaryColRef.
  ///
  /// In ru, this message translates to:
  /// **'Референс'**
  String get summaryColRef;

  /// No description provided for @summaryColDate.
  ///
  /// In ru, this message translates to:
  /// **'Дата'**
  String get summaryColDate;

  /// No description provided for @summaryColStatus.
  ///
  /// In ru, this message translates to:
  /// **'Отметка'**
  String get summaryColStatus;

  /// No description provided for @summaryColTrend.
  ///
  /// In ru, this message translates to:
  /// **'За 6 мес'**
  String get summaryColTrend;

  /// No description provided for @summaryColMed.
  ///
  /// In ru, this message translates to:
  /// **'Лекарство'**
  String get summaryColMed;

  /// No description provided for @summaryColDosage.
  ///
  /// In ru, this message translates to:
  /// **'Дозировка'**
  String get summaryColDosage;

  /// No description provided for @summaryColTimes.
  ///
  /// In ru, this message translates to:
  /// **'Время приёма'**
  String get summaryColTimes;

  /// No description provided for @summaryColCourse.
  ///
  /// In ru, this message translates to:
  /// **'Курс'**
  String get summaryColCourse;

  /// No description provided for @summaryColCheckup.
  ///
  /// In ru, this message translates to:
  /// **'Осмотр'**
  String get summaryColCheckup;

  /// No description provided for @summaryColLastVisit.
  ///
  /// In ru, this message translates to:
  /// **'Последний визит'**
  String get summaryColLastVisit;

  /// No description provided for @summaryColNextDue.
  ///
  /// In ru, this message translates to:
  /// **'Срок'**
  String get summaryColNextDue;

  /// No description provided for @summaryTrendUpShort.
  ///
  /// In ru, this message translates to:
  /// **'↑ рост'**
  String get summaryTrendUpShort;

  /// No description provided for @summaryTrendDownShort.
  ///
  /// In ru, this message translates to:
  /// **'↓ снижение'**
  String get summaryTrendDownShort;

  /// No description provided for @summaryTrendStable.
  ///
  /// In ru, this message translates to:
  /// **'без изменений'**
  String get summaryTrendStable;

  /// No description provided for @summaryCourseDay.
  ///
  /// In ru, this message translates to:
  /// **'день {day} из {total}'**
  String summaryCourseDay(int day, int total);

  /// No description provided for @summaryPermanent.
  ///
  /// In ru, this message translates to:
  /// **'постоянно'**
  String get summaryPermanent;

  /// No description provided for @summaryEmptySection.
  ///
  /// In ru, this message translates to:
  /// **'Нет данных'**
  String get summaryEmptySection;

  /// No description provided for @summaryDisclaimer.
  ///
  /// In ru, this message translates to:
  /// **'Сводка сформирована приложением по данным, которые ввёл пользователь. Не является медицинским заключением.'**
  String get summaryDisclaimer;

  /// No description provided for @summaryPage.
  ///
  /// In ru, this message translates to:
  /// **'Стр. {page} из {total}'**
  String summaryPage(int page, int total);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ro', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
