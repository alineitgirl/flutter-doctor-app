import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'meds_test_app.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('shows today schedule and courses from demo data', (
    tester,
  ) async {
    await pumpMedsApp(tester);

    expect(find.text('Сегодня принято 2 из 3'), findsOneWidget);
    expect(find.text('1 капсула · после еды'), findsOneWidget);
    expect(find.text('Осталось 12 дней'), findsOneWidget);
    expect(find.text('Осталось 7 дней'), findsOneWidget);
    expect(find.text('Отметить'), findsOneWidget);
  });

  testWidgets('marking a dose updates the counter', (tester) async {
    await pumpMedsApp(tester);

    await tester.tap(find.text('Отметить'));
    await tester.pumpAndSettle();

    expect(find.text('Сегодня принято 3 из 3'), findsOneWidget);
    expect(find.text('Отметить'), findsNothing);
  });

  testWidgets('future day has no mark buttons', (tester) async {
    await pumpMedsApp(tester);

    // Суббота, 19 декабря.
    await tester.tap(find.byKey(const Key('meds-day-5')));
    await tester.pumpAndSettle();

    expect(find.text('Суббота, 19 декабря'), findsOneWidget);
    expect(find.text('Магний B6'), findsWidgets);
    expect(find.text('Отметить'), findsNothing);
  });
}
