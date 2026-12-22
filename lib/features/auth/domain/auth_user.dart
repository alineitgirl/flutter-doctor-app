/// Вошедший пользователь.
class AuthUser {
  const AuthUser({required this.id, required this.email, this.fullName});

  final String id;
  final String email;

  /// Имя из регистрации; может отсутствовать.
  final String? fullName;

  @override
  bool operator ==(Object other) =>
      other is AuthUser &&
      other.id == id &&
      other.email == email &&
      other.fullName == fullName;

  @override
  int get hashCode => Object.hash(id, email, fullName);
}
