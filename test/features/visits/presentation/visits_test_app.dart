import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/app/routes.dart';

import '../../../helpers/pump_app.dart';

/// Приложение целиком на экране журнала визитов.
Future<ProviderContainer> pumpVisitsApp(WidgetTester tester) =>
    pumpAppAt(tester, AppRoutes.visits);

/// Прокручивает журнал до карточки с текстом и открывает её.
Future<void> openVisit(WidgetTester tester, String title) =>
    scrollToAndTap(tester, title);
