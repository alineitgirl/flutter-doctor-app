import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/app/routes.dart';
import 'package:health_app/core/security/biometric_auth.dart';
import 'package:health_app/features/profile/domain/app_settings.dart';
import 'package:health_app/features/profile/presentation/profile_providers.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/pump_app.dart';

class _FakeBiometric implements BiometricAuth {
  _FakeBiometric({this.available = true, this.succeeds = true});

  final bool available;
  bool succeeds;
  int prompts = 0;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<bool> authenticate({
    required String reason,
    required String title,
    required String cancel,
  }) async {
    prompts++;
    return succeeds;
  }
}

Future<ProviderContainer> _pumpProfile(
  WidgetTester tester, {
  BiometricAuth? biometric,
  Map<String, Object> preferences = const {},
  String location = AppRoutes.profile,
}) => pumpAppAt(
  tester,
  location,
  preferences: preferences,
  overrides: [
    biometricAuthProvider.overrideWithValue(biometric ?? _FakeBiometric()),
  ],
);

Finder _switchIn(String title) => find.descendant(
  of: find.ancestor(of: find.text(title), matching: find.byType(Row)).first,
  matching: find.byType(Switch),
);

void main() {
  testWidgets('header shows name, email and initial', (tester) async {
    await _pumpProfile(tester);

    expect(find.text('Анна'), findsOneWidget);
    expect(find.text('demo@health.local'), findsOneWidget);
    expect(find.text('А'), findsOneWidget);
    expect(find.text('Личные данные'), findsOneWidget);
  });

  testWidgets('name is edited in personal data and shown on home', (
    tester,
  ) async {
    await _pumpProfile(tester);

    await tester.tap(find.text('Личные данные'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('profile-name')), ' ');
    await tester.tap(find.byKey(const Key('profile-save')));
    await tester.pumpAndSettle();
    expect(find.text('Обязательное поле'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('profile-name')), 'Мария');
    await tester.tap(find.byKey(const Key('profile-save')));
    await tester.pumpAndSettle();

    expect(find.text('Мария'), findsOneWidget);
    expect(find.text('М'), findsOneWidget);
  });

  testWidgets('language switch changes the interface and is saved', (
    tester,
  ) async {
    final container = await _pumpProfile(tester);

    await tester.tap(find.bySemanticsLabel('Română'));
    await tester.pumpAndSettle();

    expect(find.text('Date personale'), findsOneWidget);
    expect(find.text('Limba'), findsOneWidget);
    expect(
      container.read(appSettingsControllerProvider).language,
      AppLanguage.ro,
    );

    await tester.tap(find.bySemanticsLabel('Русский'));
    await tester.pumpAndSettle();
    expect(find.text('Личные данные'), findsOneWidget);
  });

  testWidgets('notifications switch is saved', (tester) async {
    final container = await _pumpProfile(tester);

    expect(tester.widget<Switch>(_switchIn('Уведомления')).value, isTrue);
    await tester.tap(_switchIn('Уведомления'));
    await tester.pumpAndSettle();

    expect(tester.widget<Switch>(_switchIn('Уведомления')).value, isFalse);
    expect(
      container.read(appSettingsControllerProvider).notificationsEnabled,
      isFalse,
    );
  });

  testWidgets('biometric is enabled only after a successful check', (
    tester,
  ) async {
    final biometric = _FakeBiometric(succeeds: false);
    final container = await _pumpProfile(tester, biometric: biometric);

    await tester.tap(_switchIn('Вход по отпечатку'));
    await tester.pumpAndSettle();
    expect(
      find.text('Не удалось подтвердить. Попробуйте ещё раз'),
      findsOneWidget,
    );
    expect(
      container.read(appSettingsControllerProvider).biometricEnabled,
      isFalse,
    );

    biometric.succeeds = true;
    await tester.tap(_switchIn('Вход по отпечатку'));
    await tester.pumpAndSettle();
    expect(
      container.read(appSettingsControllerProvider).biometricEnabled,
      isTrue,
    );
    expect(biometric.prompts, 2);
  });

  testWidgets('biometric switch is disabled without hardware', (tester) async {
    await _pumpProfile(tester, biometric: _FakeBiometric(available: false));

    expect(
      tester.widget<Switch>(_switchIn('Вход по отпечатку')).onChanged,
      isNull,
    );
    expect(
      find.text('Недоступно: на устройстве не настроен отпечаток или лицо'),
      findsOneWidget,
    );
  });

  testWidgets('app starts locked when biometric login is on', (tester) async {
    final biometric = _FakeBiometric(succeeds: false);
    await _pumpProfile(
      tester,
      biometric: biometric,
      location: AppRoutes.home,
      preferences: {'settings.biometric': true},
    );

    // Первая попытка запускается сама и не проходит.
    expect(find.text('Данные защищены'), findsOneWidget);
    expect(
      find.text('Не удалось подтвердить. Попробуйте ещё раз'),
      findsOneWidget,
    );
    expect(find.text('Ваше здоровье'), findsNothing);

    biometric.succeeds = true;
    await tester.tap(find.text('Разблокировать'));
    await tester.pumpAndSettle();
    expect(find.text('Данные защищены'), findsNothing);
    expect(find.text('Ваше здоровье'), findsOneWidget);
  });

  testWidgets('locked app can sign out instead', (tester) async {
    // На приветствии бесконечная анимация; в тесте как при reduce-motion.
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

    await _pumpProfile(
      tester,
      biometric: _FakeBiometric(succeeds: false),
      location: AppRoutes.home,
      preferences: {'settings.biometric': true},
    );

    await tester.tap(find.text('Выйти и войти по паролю'));
    await tester.pumpAndSettle();

    expect(find.text('Данные защищены'), findsNothing);
    expect(find.text('Здоровье под контролем'), findsOneWidget);
  });
}
