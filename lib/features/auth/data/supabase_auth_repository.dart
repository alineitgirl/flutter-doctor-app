import 'package:supabase_flutter/supabase_flutter.dart' hide AuthUser;

import '../../../core/supabase/supabase_guard.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_user.dart';

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client);

  final SupabaseClient _client;

  GoTrueClient get _auth => _client.auth;

  static AuthUser? _toAuthUser(User? user) => user == null
      ? null
      : AuthUser(
          id: user.id,
          email: user.email ?? '',
          fullName: user.userMetadata?['full_name'] as String?,
        );

  @override
  AuthUser? get currentUser => _toAuthUser(_auth.currentUser);

  @override
  Stream<AuthUser?> authStateChanges() =>
      _auth.onAuthStateChange.map((state) => _toAuthUser(state.session?.user));

  @override
  Future<void> signIn({required String email, required String password}) =>
      guardSupabase(
        () => _auth.signInWithPassword(email: email.trim(), password: password),
      );

  @override
  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
  }) => guardSupabase(
    () => _auth.signUp(
      email: email.trim(),
      password: password,
      data: {'full_name': fullName.trim()},
    ),
  );

  @override
  Future<void> sendPasswordReset(String email) =>
      guardSupabase(() => _auth.resetPasswordForEmail(email.trim()));

  @override
  Future<void> signOut() => guardSupabase(() => _auth.signOut());
}
