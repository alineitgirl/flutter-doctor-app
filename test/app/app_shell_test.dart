import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/app/routes.dart';

import '../helpers/pump_app.dart';

void main() {
  testWidgets('starts on Home and switches to Plan tab', (tester) async {
    await pumpAppAt(tester, AppRoutes.home);

    expect(find.text('Главная'), findsWidgets);
    expect(find.text('Ваше здоровье'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('План'));
    await tester.pumpAndSettle();

    expect(find.text('План осмотров'), findsWidgets);
  });
}
