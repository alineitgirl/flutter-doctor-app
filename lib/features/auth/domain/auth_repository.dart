import 'auth_user.dart';

/// Вход и регистрация. Ошибки приходят как `Failure` из `core/errors`.
abstract interface class AuthRepository {
  /// Текущий пользователь или `null`, если сессии нет.
  AuthUser? get currentUser;

  /// Изменения сессии: вход, выход, обновление токена.
  Stream<AuthUser?> authStateChanges();

  Future<void> signIn({required String email, required String password});

  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
  });

  /// Письмо со ссылкой для сброса пароля.
  Future<void> sendPasswordReset(String email);

  Future<void> signOut();
}
