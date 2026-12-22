import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_app/app/app.dart';
import 'package:health_app/app/router.dart';
import 'package:health_app/core/providers/clock_provider.dart';
import 'package:material_ui/material_ui.dart';

/// Четверг, 17 декабря 2026, полдень.
final testNow = DateTime(2026, 12, 17, 12);

/// Приложение целиком на [location], фиксированная дата [testNow],
/// экран телефона 390×844 как на макетах.
///
/// [overrides] — дополнительные подмены провайдеров (например, вход).
Future<ProviderContainer> pumpAppAt(
  WidgetTester tester,
  String location, {
  List<Override> overrides = const [],
}) async {
  GoogleFonts.config.allowRuntimeFetching = false;
  tester.view
    ..physicalSize = const Size(1170, 2532)
    ..devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final container = ProviderContainer(
    overrides: [clockProvider.overrideWithValue(() => testNow), ...overrides],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const HealthApp()),
  );
  await tester.pumpAndSettle();
  container.read(routerProvider).go(location);
  await tester.pumpAndSettle();
  return container;
}

/// Прокручивает основной список до текста и нажимает на него.
Future<void> scrollToAndTap(WidgetTester tester, String text) async {
  await tester.scrollUntilVisible(
    find.text(text),
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}
