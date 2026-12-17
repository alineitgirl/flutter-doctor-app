import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_app/app/theme/app_theme.dart';
import 'package:health_app/core/providers/clock_provider.dart';
import 'package:health_app/features/plan/presentation/plan_screen.dart';
import 'package:health_app/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> pumpPlan(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          clockProvider.overrideWithValue(() => DateTime(2026, 12, 17)),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          locale: const Locale('ru'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: const PlanScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows plan summary from demo data', (tester) async {
    await pumpPlan(tester);

    expect(find.text('9 из 11 пунктов в порядке'), findsOneWidget);
    expect(find.text('82%'), findsOneWidget);
    expect(find.text('Был 14 месяцев назад · раз в год'), findsOneWidget);
    expect(find.text('Через 2 недели · раз в полгода'), findsOneWidget);
  });

  testWidgets('overdue filter leaves only overdue items', (tester) async {
    await pumpPlan(tester);

    await tester.tap(find.byKey(const Key('plan-filter-overdue')));
    await tester.pumpAndSettle();

    expect(find.text('Окулист'), findsOneWidget);
    expect(find.text('Стоматолог'), findsNothing);
    expect(find.text('Терапевт'), findsNothing);
  });
}
