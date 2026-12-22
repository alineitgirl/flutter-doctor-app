import 'package:shared_preferences/shared_preferences.dart';

import '../domain/app_settings.dart';

/// Хранение настроек в SharedPreferences. Медицинских данных здесь нет.
class SettingsStore {
  const SettingsStore(this._prefs);

  final SharedPreferences _prefs;

  static const _language = 'settings.language';
  static const _notifications = 'settings.notifications';
  static const _biometric = 'settings.biometric';

  AppSettings load() => AppSettings(
    language:
        AppLanguage.values.asNameMap()[_prefs.getString(_language)] ??
        AppLanguage.ru,
    notificationsEnabled: _prefs.getBool(_notifications) ?? true,
    biometricEnabled: _prefs.getBool(_biometric) ?? false,
  );

  Future<void> save(AppSettings s) async {
    await _prefs.setString(_language, s.language.name);
    await _prefs.setBool(_notifications, s.notificationsEnabled);
    await _prefs.setBool(_biometric, s.biometricEnabled);
  }
}
