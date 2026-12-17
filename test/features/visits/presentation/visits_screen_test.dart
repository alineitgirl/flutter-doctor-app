import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'visits_test_app.dart';

void main() {
  testWidgets('shows yearly stats and the timeline', (tester) async {
    await pumpVisitsApp(tester);

    expect(find.text('Журнал визитов'), findsOneWidget);
    // 12 демо-визитов, окулист был 14 месяцев назад.
    expect(find.text('11'), findsOneWidget);
    expect(find.text('визитов за год'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('с документами'), findsOneWidget);
    // Новые сверху: давление два месяца назад.
    expect(find.text('Давление'), findsOneWidget);
    expect(find.text('17'), findsWidgets);
    expect(find.text('окт'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Терапевт, Н. Попеску'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Поликлиника №2'), findsWidgets);
    expect(find.text('2 файла'), findsOneWidget);
  });

  testWidgets('add button opens the new visit form', (tester) async {
    await pumpVisitsApp(tester);

    await tester.tap(find.byTooltip('Добавить визит'));
    await tester.pumpAndSettle();

    expect(find.text('Новый визит'), findsOneWidget);
    expect(find.text('Сохранить визит'), findsOneWidget);
  });
}
