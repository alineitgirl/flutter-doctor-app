import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_app/app/app.dart';
import 'package:health_app/core/providers/clock_provider.dart';
import 'package:health_app/features/plan/presentation/widgets/plan_item_tile.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  /// Приложение целиком (стартует на Главной), четверг 17.12.2026, 12:00.
  Future<void> pumpHome(WidgetTester tester) async {
    // Экран телефона как на макете: 390×844.
    tester.view
      ..physicalSize = const Size(1170, 2532)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          clockProvider.overrideWithValue(() => DateTime(2026, 12, 17, 12)),
        ],
        child: const HealthApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows greeting and care index', (tester) async {
    await pumpHome(tester);

    expect(find.text('Добрый день'), findsOneWidget);
    expect(find.text('Ваше здоровье'), findsOneWidget);
    expect(find.text('9 из 11 пунктов плана в порядке'), findsOneWidget);
    expect(find.text('82%'), findsOneWidget);
  });

  testWidgets('attention section lists top three plan items', (tester) async {
    await pumpHome(tester);

    expect(find.byType(PlanItemTile), findsNWidgets(3));
    expect(find.text('Окулист'), findsOneWidget);
    expect(find.text('Был 14 месяцев назад'), findsOneWidget);
    expect(find.text('Стоматолог'), findsOneWidget);
    expect(find.text('Через 2 недели'), findsOneWidget);
    expect(find.text('Анализ крови'), findsOneWidget);
  });

  testWidgets('marking next dose moves to the following one', (tester) async {
    await pumpHome(tester);

    expect(find.text('Магний B6'), findsOneWidget);
    expect(find.text('Сегодня в 21:00'), findsOneWidget);

    // Листаем до конца: нижний отступ списка держит карточку над навигацией.
    await tester.drag(find.byType(ListView), const Offset(0, -1000));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Отметить'));
    await tester.pumpAndSettle();

    expect(find.text('Витамин D3'), findsOneWidget);
    expect(find.text('Завтра в 09:00'), findsOneWidget);
  });

  testWidgets('open plan link navigates to plan tab', (tester) async {
    await pumpHome(tester);

    await tester.tap(find.text('Открыть план →'));
    await tester.pumpAndSettle();

    expect(find.text('9 из 11 пунктов в порядке'), findsOneWidget);
  });
}
