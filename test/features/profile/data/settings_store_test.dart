import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/profile/data/settings_store.dart';
import 'package:health_app/features/profile/domain/app_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('defaults and round trip', () async {
    SharedPreferences.setMockInitialValues({});
    final store = SettingsStore(await SharedPreferences.getInstance());
    expect(store.load(), const AppSettings());

    const changed = AppSettings(
      language: AppLanguage.ro,
      notificationsEnabled: false,
      biometricEnabled: true,
    );
    await store.save(changed);
    expect(store.load(), changed);
  });

  test('unknown language falls back to russian', () async {
    SharedPreferences.setMockInitialValues({'settings.language': 'de'});
    final store = SettingsStore(await SharedPreferences.getInstance());
    expect(store.load().language, AppLanguage.ru);
  });
}
