import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/config/env.dart';
import '../../../core/supabase/supabase_providers.dart';
import '../data/demo_auth_repository.dart';
import '../data/supabase_auth_repository.dart';
import '../domain/auth_repository.dart';

part 'auth_providers.g.dart';

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => Env.hasSupabase
    ? SupabaseAuthRepository(ref.watch(supabaseClientProvider))
    : DemoAuthRepository();

/// Id вошедшего пользователя или `null`.
///
/// Репозитории данных следят за ним: при смене пользователя они
/// пересоздаются, и keepAlive-контроллеры не показывают чужие данные.
@Riverpod(keepAlive: true)
class CurrentUserId extends _$CurrentUserId {
  @override
  String? build() {
    final repo = ref.watch(authRepositoryProvider);
    final sub = repo.authStateChanges().listen((user) => state = user?.id);
    ref.onDispose(sub.cancel);
    return repo.currentUser?.id;
  }
}
