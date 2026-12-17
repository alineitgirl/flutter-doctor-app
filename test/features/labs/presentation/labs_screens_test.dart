import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/app/routes.dart';
import 'package:health_app/features/labs/presentation/add_measurement_sheet.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/pump_app.dart';

void main() {
  test('parseLabValue accepts comma and dot, rejects non-positive', () {
    expect(parseLabValue('5,1'), 5.1);
    expect(parseLabValue(' 128 '), 128);
    expect(parseLabValue('4.85'), 4.85);
    expect(parseLabValue('0'), isNull);
    expect(parseLabValue(''), isNull);
    expect(parseLabValue('1,2,3'), isNull);
  });

  testWidgets('labs screen shows tiles and the latest report', (tester) async {
    await pumpAppAt(tester, AppRoutes.labs);

    expect(find.text('Анализы'), findsWidgets);
    expect(find.text('Сфотографируйте бланк анализов'), findsOneWidget);
    expect(find.text('Ферритин'), findsOneWidget);
    expect(find.text('Ниже нормы'), findsOneWidget);
    expect(find.text('Гемоглобин'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Последний бланк'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('12 дек · 8 показателей'), findsOneWidget);
    expect(find.text('1 вне нормы'), findsOneWidget);
  });

  testWidgets('indicator screen shows history, period filter and hint', (
    tester,
  ) async {
    await pumpAppAt(tester, AppRoutes.labs);
    await tester.tap(find.text('Ферритин'));
    await tester.pumpAndSettle();

    expect(find.text('Последнее · 12 дек'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('График: Ферритин')), findsOneWidget);
    expect(find.text('норма 30–150'), findsOneWidget);
    // 6 месяцев по умолчанию: все шесть бланков, июльский самый старый.
    await tester.scrollUntilVisible(
      find.text('12 июля'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    const hint =
        'Значение ниже референса. Покажите динамику врачу: '
        'это не диагноз, а повод обсудить.';
    await tester.scrollUntilVisible(
      find.text(hint),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text(hint), findsOneWidget);

    // Обратно к началу списка, к переключателю периода.
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 3000));
    await tester.pumpAndSettle();
    await tester.tap(find.text('3 мес'));
    await tester.pumpAndSettle();
    expect(find.text('12 июля'), findsNothing);
    expect(find.text('12 октября'), findsOneWidget);
  });

  testWidgets('adding a value updates the latest card', (tester) async {
    await pumpAppAt(tester, AppRoutes.indicator('ferritin'));

    await tester.tap(find.byTooltip('Добавить значение'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('measurement-save')));
    await tester.pumpAndSettle();
    expect(find.text('Введите число больше нуля'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('measurement-value')), '32,5');
    await tester.tap(find.byKey(const Key('measurement-save')));
    await tester.pumpAndSettle();

    expect(find.text('Последнее · 17 дек'), findsOneWidget);
    expect(find.text('32,5 мкг/л', findRichText: true), findsWidgets);
    expect(find.textContaining('Значение ниже референса'), findsNothing);
  });
}
