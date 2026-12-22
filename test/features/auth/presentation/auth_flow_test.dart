import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/app/routes.dart';
import 'package:health_app/features/auth/data/demo_auth_repository.dart';
import 'package:health_app/features/auth/presentation/auth_providers.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/pump_app.dart';

Future<void> pumpSignedOut(WidgetTester tester) async {
  // Карточки приветствия «парят» бесконечно; в тестах как при reduce-motion.
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

  await pumpAppAt(
    tester,
    AppRoutes.home,
    overrides: [
      authRepositoryProvider.overrideWithValue(
        DemoAuthRepository(signedIn: false),
      ),
    ],
  );
}

Finder field(int index) => find.byType(TextFormField).at(index);

void main() {
  testWidgets('signed out user lands on onboarding', (tester) async {
    await pumpSignedOut(tester);

    expect(find.text('Здоровье под контролем'), findsOneWidget);
    expect(find.text('Ваше здоровье'), findsNothing);

    await tester.tap(find.text('У меня уже есть аккаунт'));
    await tester.pumpAndSettle();

    expect(find.text('С возвращением'), findsOneWidget);
    expect(find.text('Забыли пароль?'), findsOneWidget);
  });

  testWidgets('login validates and reports wrong password', (tester) async {
    await pumpSignedOut(tester);
    await tester.tap(find.text('У меня уже есть аккаунт'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Войти'));
    await tester.pumpAndSettle();
    expect(find.text('Введите корректную почту'), findsOneWidget);
    expect(find.text('Обязательное поле'), findsOneWidget);

    await tester.enterText(field(0), 'demo@health.local');
    await tester.enterText(field(1), 'wrong-password');
    await tester.tap(find.text('Войти'));
    await tester.pumpAndSettle();
    expect(find.text('Неверная почта или пароль'), findsOneWidget);

    await tester.enterText(field(1), DemoAuthRepository.demoPassword);
    await tester.tap(find.text('Войти'));
    await tester.pumpAndSettle();
    expect(find.text('Ваше здоровье'), findsOneWidget);
  });

  testWidgets('sign up from onboarding, then sign out', (tester) async {
    await pumpSignedOut(tester);
    await tester.tap(find.text('Начать'));
    await tester.pumpAndSettle();

    expect(find.text('Создать аккаунт'), findsWidgets);
    await tester.enterText(field(0), 'Мария');
    await tester.enterText(field(1), 'maria@example.com');
    await tester.enterText(field(2), 'short');
    await tester.tap(find.widgetWithText(InkWell, 'Создать аккаунт'));
    await tester.pumpAndSettle();
    expect(find.text('Не меньше 8 символов'), findsOneWidget);

    await tester.enterText(field(2), 'long-enough');
    await tester.tap(find.widgetWithText(InkWell, 'Создать аккаунт'));
    await tester.pumpAndSettle();
    expect(find.text('Ваше здоровье'), findsOneWidget);

    await tester.tap(find.text('Профиль'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Выйти'));
    await tester.pumpAndSettle();
    expect(find.text('Выйти из аккаунта?'), findsOneWidget);
    await tester.tap(find.text('Выйти').last);
    await tester.pumpAndSettle();
    expect(find.text('Здоровье под контролем'), findsOneWidget);
  });

  testWidgets('password reset sends a letter', (tester) async {
    await pumpSignedOut(tester);
    await tester.tap(find.text('У меня уже есть аккаунт'));
    await tester.pumpAndSettle();

    await tester.enterText(field(0), 'demo@health.local');
    await tester.tap(find.text('Забыли пароль?'));
    await tester.pumpAndSettle();
    expect(find.text('Сброс пароля'), findsOneWidget);

    await tester.tap(find.text('Отправить'));
    await tester.pumpAndSettle();
    expect(find.text('Письмо отправлено, проверьте почту'), findsOneWidget);
  });
}
