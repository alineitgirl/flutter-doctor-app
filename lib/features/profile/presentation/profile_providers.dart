import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/config/env.dart';
import '../../../core/providers/shared_preferences_provider.dart';
import '../../../core/supabase/supabase_providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../data/demo_profile_repository.dart';
import '../data/settings_store.dart';
import '../data/supabase_profile_repository.dart';
import '../domain/app_settings.dart';
import '../domain/profile.dart';
import '../domain/profile_repository.dart';

part 'profile_providers.g.dart';

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) {
  ref.watch(currentUserIdProvider);
  return Env.hasSupabase
      ? SupabaseProfileRepository(ref.watch(supabaseClientProvider))
      : DemoProfileRepository(ref.watch(authRepositoryProvider));
}

/// Профиль вошедшего пользователя; `null`, если сессии нет.
@Riverpod(keepAlive: true)
class ProfileController extends _$ProfileController {
  @override
  Future<Profile?> build() async {
    final userId = ref.watch(currentUserIdProvider);
    if (userId == null) return null;
    return ref.watch(profileRepositoryProvider).profile();
  }

  Future<void> updateFullName(String fullName) async {
    final saved = await ref
        .read(profileRepositoryProvider)
        .updateFullName(fullName);
    state = AsyncData(saved);
  }
}

/// Настройки устройства: язык, уведомления, вход по отпечатку.
@Riverpod(keepAlive: true)
class AppSettingsController extends _$AppSettingsController {
  SettingsStore get _store =>
      SettingsStore(ref.read(sharedPreferencesProvider));

  @override
  AppSettings build() =>
      SettingsStore(ref.watch(sharedPreferencesProvider)).load();

  Future<void> _update(AppSettings next) async {
    state = next;
    await _store.save(next);
  }

  Future<void> setLanguage(AppLanguage language) =>
      _update(state.copyWith(language: language));

  Future<void> setNotifications({required bool enabled}) =>
      _update(state.copyWith(notificationsEnabled: enabled));

  Future<void> setBiometric({required bool enabled}) =>
      _update(state.copyWith(biometricEnabled: enabled));
}
