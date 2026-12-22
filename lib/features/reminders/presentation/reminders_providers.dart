import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/router.dart';
import '../../../app/routes.dart';
import '../../../core/providers/clock_provider.dart';
import '../../../core/providers/shared_preferences_provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../meds/presentation/meds_providers.dart';
import '../../plan/presentation/plan_providers.dart';
import '../../profile/presentation/profile_providers.dart';
import '../../visits/presentation/visits_providers.dart';
import '../data/local_notification_scheduler.dart';
import '../domain/reminder.dart';
import '../domain/reminders_calculator.dart';

part 'reminders_providers.g.dart';

const _permissionAskedKey = 'reminders.permissionAsked';

AppLocalizations _l10n(Ref ref) => lookupAppLocalizations(
  Locale(ref.read(appSettingsControllerProvider).language.name),
);

@Riverpod(keepAlive: true)
NotificationScheduler notificationScheduler(Ref ref) {
  final l10n = _l10n(ref);
  return LocalNotificationScheduler(
    channelName: l10n.reminderChannelName,
    channelDescription: l10n.reminderChannelDescription,
  );
}

/// Разрешены ли уведомления в настройках телефона (для подписи в профиле).
@riverpod
Future<bool> notificationsPermitted(Ref ref) =>
    ref.watch(notificationSchedulerProvider).isPermitted();

/// Держит запланированные уведомления в соответствии с данными.
///
/// Пересчитывается при изменении лекарств, отметок, визитов, плана, языка
/// и настройки «Уведомления». Без входа или с выключенной настройкой все
/// уведомления снимаются — на общем телефоне не придут чужие.
@Riverpod(keepAlive: true)
Future<void> remindersSync(Ref ref) async {
  final scheduler = ref.watch(notificationSchedulerProvider);
  await scheduler.initialize(
    onOpen: (route) => ref.read(routerProvider).go(route),
  );

  final settings = ref.watch(appSettingsControllerProvider);
  final userId = ref.watch(currentUserIdProvider);
  if (!settings.notificationsEnabled || userId == null) {
    if (ref.mounted) await scheduler.cancelAll();
    return;
  }

  // Один раз спрашиваем системное разрешение (Android 13+), дальше
  // пользователь управляет им переключателем в профиле.
  final prefs = ref.read(sharedPreferencesProvider);
  if (prefs.getBool(_permissionAskedKey) != true) {
    await prefs.setBool(_permissionAskedKey, true);
    await scheduler.requestPermission();
    ref.invalidate(notificationsPermittedProvider);
  }

  final meds = await ref.watch(medsControllerProvider.future);
  final plan = await ref.watch(planOverviewProvider.future);
  final visits = await ref.watch(visitsControllerProvider.future);
  final now = ref.watch(clockProvider)();

  final reminders = buildReminders(
    meds: meds.meds,
    marks: meds.marks,
    planItems: plan.items,
    visits: visits,
    now: now,
  );
  // За время загрузки данные могли смениться: устаревший пересчёт не
  // должен перезаписать свежий.
  if (!ref.mounted) return;
  final l10n = lookupAppLocalizations(Locale(settings.language.name));
  await scheduler.replaceAll([
    for (final r in reminders) toNotification(r, l10n),
  ]);
}

/// Текст уведомления. Только факты о сроке и времени приёма, без советов.
ScheduledNotification toNotification(Reminder r, AppLocalizations l10n) {
  final (title, body, route) = switch (r.subject) {
    DoseReminder(:final medicationName, :final dosage, :final time) => (
      l10n.reminderDoseTitle(medicationName, dosage),
      l10n.reminderDoseBody(time.label),
      AppRoutes.meds,
    ),
    CheckupReminder(:final ruleTitle, :final stage) => (
      switch (stage) {
        CheckupStage.soon => l10n.reminderCheckupSoon(ruleTitle),
        CheckupStage.due => l10n.reminderCheckupDue(ruleTitle),
        CheckupStage.overdue => l10n.reminderCheckupOverdue(ruleTitle),
      },
      l10n.reminderCheckupBody,
      AppRoutes.plan,
    ),
  };
  return ScheduledNotification(
    id: r.id,
    at: r.at,
    title: title,
    body: body,
    payload: route,
  );
}
