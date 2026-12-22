import 'dart:async';

import '../../../core/errors/failure.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_user.dart';

/// Вход без сервера (режим без Supabase и тесты).
///
/// По умолчанию демо-пользователь уже вошёл, чтобы приложение открывалось
/// сразу на Главной. Пароль демо-аккаунта — [demoPassword].
class DemoAuthRepository implements AuthRepository {
  DemoAuthRepository({bool signedIn = true})
    : _user = signedIn ? demoUser : null;

  static const demoUser = AuthUser(
    id: 'demo-user',
    email: 'demo@health.local',
    fullName: 'Анна',
  );
  static const demoPassword = 'demo12345';

  AuthUser? _user;
  final _changes = StreamController<AuthUser?>.broadcast();
  final _accounts = <String, String>{demoUser.email: demoPassword};

  @override
  AuthUser? get currentUser => _user;

  @override
  Stream<AuthUser?> authStateChanges() => _changes.stream;

  void _set(AuthUser? user) {
    _user = user;
    _changes.add(user);
  }

  @override
  Future<void> signIn({required String email, required String password}) async {
    final key = email.trim().toLowerCase();
    if (_accounts[key] != password) throw const InvalidCredentialsFailure();
    _set(key == demoUser.email ? demoUser : AuthUser(id: key, email: key));
  }

  @override
  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final key = email.trim().toLowerCase();
    if (_accounts.containsKey(key)) throw const EmailTakenFailure();
    _accounts[key] = password;
    _set(AuthUser(id: key, email: key, fullName: fullName.trim()));
  }

  @override
  Future<void> sendPasswordReset(String email) async {}

  @override
  Future<void> signOut() async => _set(null);
}
