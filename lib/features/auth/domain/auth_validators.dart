/// Минимальная длина пароля; совпадает с `minimum_password_length` в
/// supabase/config.jsonc.
const minPasswordLength = 8;

final _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

/// Простая проверка формата почты; окончательно её проверяет сервер.
bool isValidEmail(String value) => _emailPattern.hasMatch(value.trim());

bool isValidPassword(String value) => value.length >= minPasswordLength;
