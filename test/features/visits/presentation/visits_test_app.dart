import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_app/app/app.dart';
import 'package:health_app/app/router.dart';
import 'package:health_app/app/routes.dart';
import 'package:health_app/core/providers/clock_provider.dart';
import 'package:material_ui/material_ui.dart';

/// Приложение целиком на экране журнала, четверг 17.12.2026, 12:00,
/// экран телефона 390×844.
Future<ProviderContainer> pumpVisitsApp(WidgetTester tester) async {
  GoogleFonts.config.allowRuntimeFetching = false;
  tester.view
    ..physicalSize = const Size(1170, 2532)
    ..devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final container = ProviderContainer(
    overrides: [
      clockProvider.overrideWithValue(() => DateTime(2026, 12, 17, 12)),
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const HealthApp()),
  );
  await tester.pumpAndSettle();
  container.read(routerProvider).go(AppRoutes.visits);
  await tester.pumpAndSettle();
  return container;
}

/// Прокручивает журнал до карточки с текстом и открывает её.
Future<void> openVisit(WidgetTester tester, String title) async {
  await tester.scrollUntilVisible(
    find.text(title),
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text(title));
  await tester.pumpAndSettle();
}
