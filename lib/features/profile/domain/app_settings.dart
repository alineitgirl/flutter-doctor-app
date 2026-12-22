/// Язык интерфейса.
enum AppLanguage { ru, ro }

/// Настройки устройства (не синхронизируются между устройствами).
class AppSettings {
  const AppSettings({
    this.language = AppLanguage.ru,
    this.notificationsEnabled = true,
    this.biometricEnabled = false,
  });

  final AppLanguage language;

  /// Разрешены ли напоминания о лекарствах и осмотрах.
  final bool notificationsEnabled;

  /// Запрашивать отпечаток при открытии приложения.
  final bool biometricEnabled;

  AppSettings copyWith({
    AppLanguage? language,
    bool? notificationsEnabled,
    bool? biometricEnabled,
  }) => AppSettings(
    language: language ?? this.language,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    biometricEnabled: biometricEnabled ?? this.biometricEnabled,
  );

  @override
  bool operator ==(Object other) =>
      other is AppSettings &&
      other.language == language &&
      other.notificationsEnabled == notificationsEnabled &&
      other.biometricEnabled == biometricEnabled;

  @override
  int get hashCode =>
      Object.hash(language, notificationsEnabled, biometricEnabled);
}
