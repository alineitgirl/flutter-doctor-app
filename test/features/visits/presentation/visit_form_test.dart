import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/app/router.dart';
import 'package:health_app/app/routes.dart';
import 'package:health_app/features/plan/domain/plan_status.dart';
import 'package:health_app/features/plan/presentation/plan_providers.dart';
import 'package:health_app/features/visits/presentation/visits_providers.dart';
import 'package:material_ui/material_ui.dart';

import 'visits_test_app.dart';

void main() {
  testWidgets('specialty is required', (tester) async {
    await pumpVisitsApp(tester);
    await tester.tap(find.byTooltip('Добавить визит'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('visit-save')));
    await tester.pumpAndSettle();

    expect(find.text('Обязательное поле'), findsOneWidget);
    expect(find.text('Новый визит'), findsOneWidget);
  });

  testWidgets('new visit to the ophthalmologist updates the plan', (
    tester,
  ) async {
    final container = await pumpVisitsApp(tester);
    await tester.tap(find.byTooltip('Добавить визит'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('visit-specialty')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Окулист').last);
    await tester.pumpAndSettle();
    // Подсказка о следующем осмотре по правилу (раз в 12 месяцев).
    expect(find.text('Через 12 месяцев · 17.12.2027'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('visit-doctor')), 'Е. Мунтяну');
    await tester.tap(find.byKey(const Key('visit-save')));
    await tester.pumpAndSettle();

    expect(find.text('Журнал визитов'), findsOneWidget);
    expect(find.text('Окулист, Е. Мунтяну'), findsOneWidget);

    container.read(routerProvider).go(AppRoutes.plan);
    await tester.pumpAndSettle();
    expect(find.text('10 из 11 пунктов в порядке'), findsOneWidget);
  });

  testWidgets('visit outside the plan needs a specialty name', (tester) async {
    final container = await pumpVisitsApp(tester);
    await tester.tap(find.byTooltip('Добавить визит'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('visit-specialty')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Другой специалист').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('visit-save')));
    await tester.pumpAndSettle();
    expect(find.text('Обязательное поле'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('visit-specialty-name')),
      'Эндокринолог',
    );
    await tester.tap(find.byKey(const Key('visit-save')));
    await tester.pumpAndSettle();

    expect(find.text('Эндокринолог'), findsOneWidget);
    final plan = await container.read(planOverviewProvider.future);
    expect(plan.okCount, 9);
  });

  testWidgets('editing a visit updates its card', (tester) async {
    await pumpVisitsApp(tester);
    await openVisit(tester, 'Давление');

    expect(find.text('Визит'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('visit-conclusion')),
      '118/76, норма для меня',
    );
    await tester.tap(find.byKey(const Key('visit-save')));
    await tester.pumpAndSettle();

    expect(find.text('118/76, норма для меня'), findsOneWidget);
    expect(find.text('120/80'), findsNothing);
  });

  testWidgets('deleting the dentist visit makes it overdue in the plan', (
    tester,
  ) async {
    final container = await pumpVisitsApp(tester);
    await openVisit(tester, 'Стоматолог, А. Чебан');

    await tester.tap(find.byKey(const Key('visit-delete')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удалить'));
    await tester.pumpAndSettle();

    expect(find.text('Журнал визитов'), findsOneWidget);
    expect(find.text('Стоматолог, А. Чебан'), findsNothing);
    final visits = await container.read(visitsControllerProvider.future);
    expect(visits.any((v) => v.ruleId == 'dentist'), isFalse);
    final plan = await container.read(planOverviewProvider.future);
    final dentist = plan.items.firstWhere((i) => i.rule.id == 'dentist');
    expect(dentist.status, PlanStatus.overdue);
  });
}
