import 'profile.dart';

abstract interface class ProfileRepository {
  Future<Profile> profile();

  Future<Profile> updateFullName(String fullName);
}
