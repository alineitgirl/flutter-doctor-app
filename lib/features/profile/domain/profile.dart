/// Профиль пользователя: имя из таблицы `profiles`, почта из аккаунта.
class Profile {
  const Profile({required this.id, required this.email, this.fullName});

  final String id;
  final String email;
  final String? fullName;

  /// Имя, а если его нет — почта.
  String get displayName {
    final name = fullName?.trim();
    return name == null || name.isEmpty ? email : name;
  }

  /// Буква для аватара: первая буква имени или почты.
  String get initial {
    final source = displayName.trim();
    return source.isEmpty ? '?' : source.characters.first.toUpperCase();
  }

  Profile copyWith({String? fullName}) =>
      Profile(id: id, email: email, fullName: fullName ?? this.fullName);

  @override
  bool operator ==(Object other) =>
      other is Profile &&
      other.id == id &&
      other.email == email &&
      other.fullName == fullName;

  @override
  int get hashCode => Object.hash(id, email, fullName);
}

/// Максимальная длина имени; совпадает с ограничением в БД.
const maxFullNameLength = 80;

extension on String {
  /// Символы с учётом суррогатных пар (без пакета characters).
  Iterable<String> get characters => runes.map(String.fromCharCode);
}
