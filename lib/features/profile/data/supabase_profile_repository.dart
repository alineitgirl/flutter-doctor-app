import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/errors/failure.dart';
import '../../../core/supabase/supabase_guard.dart';
import '../domain/profile.dart';
import '../domain/profile_repository.dart';

/// Имя хранится в `profiles` (строку создаёт триггер при регистрации),
/// почта — в аккаунте Auth.
class SupabaseProfileRepository implements ProfileRepository {
  SupabaseProfileRepository(this._client);

  final SupabaseClient _client;

  User get _user =>
      _client.auth.currentUser ?? (throw const UnknownFailure('not_signed_in'));

  @override
  Future<Profile> profile() => guardSupabase(() async {
    final user = _user;
    final row = await _client
        .from('profiles')
        .select('full_name')
        .eq('id', user.id)
        .maybeSingle();
    return Profile(
      id: user.id,
      email: user.email ?? '',
      fullName: row?['full_name'] as String?,
    );
  });

  @override
  Future<Profile> updateFullName(String fullName) => guardSupabase(() async {
    final user = _user;
    final row = await _client
        .from('profiles')
        .update({'full_name': fullName.trim()})
        .eq('id', user.id)
        .select('full_name')
        .single();
    return Profile(
      id: user.id,
      email: user.email ?? '',
      fullName: row['full_name'] as String?,
    );
  });
}
