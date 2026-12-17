import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_app/features/meds/presentation/meds_providers.dart';
import 'package:material_ui/material_ui.dart';

import 'meds_test_app.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> openForm(WidgetTester tester) async {
    await tester.tap(find.byKey(const Key('meds-add')));
    await tester.pumpAndSettle();
  }

  testWidgets('empty form shows validation errors', (tester) async {
    await pumpMedsApp(tester);
    await openForm(tester);

    await tester.tap(find.byKey(const Key('med-save')));
    await tester.pumpAndSettle();

    expect(find.text('Обязательное поле'), findsNWidgets(2));
  });

  testWidgets('invalid duration is rejected', (tester) async {
    await pumpMedsApp(tester);
    await openForm(tester);

    await tester.enterText(find.byKey(const Key('med-name')), 'Железо');
    await tester.enterText(find.byKey(const Key('med-dosage')), '1 таблетка');
    await tester.enterText(find.byKey(const Key('med-duration')), '0');
    await tester.ensureVisible(find.byKey(const Key('med-save')));
    await tester.tap(find.byKey(const Key('med-save')));
    await tester.pumpAndSettle();

    expect(find.text('Введите целое число больше нуля'), findsOneWidget);
  });

  testWidgets('valid form adds medication and returns to list', (tester) async {
    final container = await pumpMedsApp(tester);
    await openForm(tester);

    await tester.enterText(find.byKey(const Key('med-name')), 'Железо');
    await tester.enterText(find.byKey(const Key('med-dosage')), '1 таблетка');
    await tester.enterText(find.byKey(const Key('med-duration')), '10');
    await tester.ensureVisible(find.byKey(const Key('med-save')));
    await tester.tap(find.byKey(const Key('med-save')));
    await tester.pumpAndSettle();

    final meds = container.read(medsControllerProvider).value!.meds;
    expect(meds.map((m) => m.name), contains('Железо'));
    expect(find.text('Сегодня принято 2 из 4'), findsOneWidget);
    expect(find.text('Осталось 10 дней'), findsOneWidget);
  });
}
