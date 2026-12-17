import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:health_app/app/theme/app_theme.dart';
import 'package:health_app/core/providers/clock_provider.dart';
import 'package:health_app/features/meds/presentation/add_medication_screen.dart';
import 'package:health_app/features/meds/presentation/meds_screen.dart';
import 'package:health_app/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Четверг, 17 декабря 2026, полдень.
final testNow = DateTime(2026, 12, 17, 12);

/// Экран лекарств с роутером (для перехода в форму) и фиксированной датой.
Future<ProviderContainer> pumpMedsApp(WidgetTester tester) async {
  final container = ProviderContainer(
    overrides: [clockProvider.overrideWithValue(() => testNow)],
  );
  addTearDown(container.dispose);

  final router = GoRouter(
    initialLocation: '/meds',
    routes: [
      GoRoute(
        path: '/meds',
        builder: (_, _) => const MedsScreen(),
        routes: [
          GoRoute(path: 'new', builder: (_, _) => const AddMedicationScreen()),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: AppTheme.light(),
        locale: const Locale('ru'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}
