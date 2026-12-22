import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/app/routes.dart';
import 'package:health_app/core/utils/date_utils.dart';
import 'package:health_app/features/auth/presentation/auth_providers.dart';
import 'package:health_app/features/meds/domain/dose_slot.dart';
import 'package:health_app/features/meds/domain/dose_time.dart';
import 'package:health_app/features/meds/presentation/meds_providers.dart';

import '../../../helpers/fake_notification_scheduler.dart';
import '../../../helpers/pump_app.dart';

void main() {
  Iterable<String> titlesToday(FakeNotificationScheduler s) => [
    for (final n in s.scheduled)
      if (dateOnly(n.at) == dateOnly(testNow)) n.title,
  ];

  bool mentions(FakeNotificationScheduler s, String text) =>
      s.scheduled.any((n) => n.title.contains(text));

  testWidgets('demo data is scheduled on start; taken doses are not', (
    tester,
  ) async {
    final scheduler = FakeNotificationScheduler();
    await pumpAppAt(tester, AppRoutes.home, scheduler: scheduler);

    // Первый запуск спрашивает системное разрешение один раз.
    expect(scheduler.permissionRequests, 1);

    final magnesium = scheduler.scheduled.firstWhere(
      (n) => n.title.startsWith('Магний B6'),
    );
    expect(magnesium.at, DateTime(2026, 12, 17, 21));
    expect(magnesium.body, 'Время приёма 21:00');
    expect(magnesium.payload, AppRoutes.meds);

    // D3 в 9:00 уже прошло, Омега-3 в 14:00 отмечена — сегодня только магний.
    expect(titlesToday(scheduler), ['Магний B6 · 2 таблетки']);

    // Просроченный окулист: еженедельное напоминание, открывает план.
    final eye = scheduler.scheduled.firstWhere(
      (n) => n.title == 'Срок осмотра прошёл: Окулист',
    );
    expect(eye.payload, AppRoutes.plan);
    expect(scheduler.scheduled.every((n) => n.at.isAfter(testNow)), isTrue);
  });

  testWidgets('marking a dose removes its notification', (tester) async {
    final scheduler = FakeNotificationScheduler();
    final container = await pumpAppAt(
      tester,
      AppRoutes.meds,
      scheduler: scheduler,
    );
    final meds = container.read(medsControllerProvider).requireValue.meds;
    final magnesium = meds.firstWhere((m) => m.name == 'Магний B6');

    await container
        .read(medsControllerProvider.notifier)
        .toggleTaken(
          DoseSlot(
            medication: magnesium,
            date: dateOnly(testNow),
            time: const DoseTime(21, 0),
            taken: false,
          ),
        );
    await tester.pumpAndSettle();

    expect(titlesToday(scheduler), isEmpty);
    expect(mentions(scheduler, 'Магний B6'), isTrue); // завтрашние остались
  });

  testWidgets('turning notifications off in profile cancels all', (
    tester,
  ) async {
    final scheduler = FakeNotificationScheduler();
    await pumpAppAt(tester, AppRoutes.profile, scheduler: scheduler);
    expect(scheduler.scheduled, isNotEmpty);

    await tester.tap(find.byKey(const Key('profile-notifications')));
    await tester.pumpAndSettle();
    expect(scheduler.scheduled, isEmpty);
    expect(scheduler.cancelAllCalls, greaterThan(0));

    await tester.tap(find.byKey(const Key('profile-notifications')));
    await tester.pumpAndSettle();
    expect(scheduler.scheduled, isNotEmpty);
  });

  testWidgets('denied permission keeps the switch off', (tester) async {
    final scheduler = FakeNotificationScheduler(grantPermission: false);
    await pumpAppAt(
      tester,
      AppRoutes.profile,
      scheduler: scheduler,
      preferences: {'settings.notifications': false},
    );

    Switch toggle() =>
        tester.widget<Switch>(find.byKey(const Key('profile-notifications')));
    expect(toggle().value, isFalse);

    await tester.tap(find.byKey(const Key('profile-notifications')));
    await tester.pumpAndSettle();

    expect(toggle().value, isFalse);
    expect(
      find.text('Разрешите уведомления для приложения в настройках телефона'),
      findsOneWidget,
    );
    expect(scheduler.scheduled, isEmpty);
  });

  testWidgets('blocked in system settings shows a hint', (tester) async {
    final scheduler = FakeNotificationScheduler(grantPermission: false);
    await pumpAppAt(tester, AppRoutes.profile, scheduler: scheduler);
    expect(find.text('Запрещены в настройках телефона'), findsOneWidget);
    expect(
      tester
          .widget<Switch>(find.byKey(const Key('profile-notifications')))
          .value,
      isFalse,
    );
  });

  testWidgets('sign out cancels all notifications', (tester) async {
    // После выхода — приветствие с бесконечной анимацией; как при reduce-motion.
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

    final scheduler = FakeNotificationScheduler();
    final container = await pumpAppAt(
      tester,
      AppRoutes.home,
      scheduler: scheduler,
    );
    expect(scheduler.scheduled, isNotEmpty);

    await container.read(authRepositoryProvider).signOut();
    await tester.pumpAndSettle();
    expect(scheduler.scheduled, isEmpty);
  });

  testWidgets('switching the visit reminder off mutes that checkup', (
    tester,
  ) async {
    final scheduler = FakeNotificationScheduler();
    await pumpAppAt(
      tester,
      AppRoutes.editVisit('demo-ophthalmologist'),
      scheduler: scheduler,
    );
    expect(mentions(scheduler, 'Окулист'), isTrue);

    final toggle = find.byKey(const Key('visit-remind-next'));
    await tester.scrollUntilVisible(
      toggle,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(tester.widget<Switch>(toggle).value, isTrue);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('visit-save')));
    await tester.pumpAndSettle();

    expect(mentions(scheduler, 'Окулист'), isFalse);
    expect(mentions(scheduler, 'Магний B6'), isTrue);
  });
}
