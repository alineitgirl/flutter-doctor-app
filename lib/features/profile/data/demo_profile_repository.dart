import '../../../core/errors/failure.dart';
import '../../auth/domain/auth_repository.dart';
import '../domain/profile.dart';
import '../domain/profile_repository.dart';

/// Профиль в памяти поверх демо-входа.
class DemoProfileRepository implements ProfileRepository {
  DemoProfileRepository(this._auth);

  final AuthRepository _auth;
  String? _fullName;

  Profile _current() {
    final user = _auth.currentUser ?? (throw const UnknownFailure());
    return Profile(
      id: user.id,
      email: user.email,
      fullName: _fullName ?? user.fullName,
    );
  }

  @override
  Future<Profile> profile() async => _current();

  @override
  Future<Profile> updateFullName(String fullName) async {
    _fullName = fullName.trim();
    return _current();
  }
}
