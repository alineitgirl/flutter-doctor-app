/// Ошибки, которые слой данных отдаёт наверх вместо исключений конкретных
/// SDK (Supabase, сеть). Экран выбирает по типу понятный текст.
///
/// Сообщения исходных исключений намеренно не сохраняются: в них могут быть
/// медицинские или персональные данные.
sealed class Failure implements Exception {
  const Failure();
}

/// Нет сети или сервер недоступен.
final class NetworkFailure extends Failure {
  const NetworkFailure();
}

/// Неверная почта или пароль.
final class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure();
}

/// Аккаунт с такой почтой уже существует.
final class EmailTakenFailure extends Failure {
  const EmailTakenFailure();
}

/// Запрошенная запись или файл не найдены.
final class NotFoundFailure extends Failure {
  const NotFoundFailure();
}

/// Сервер отклонил запрос (нет прав, сессия истекла и т. п.).
final class UnknownFailure extends Failure {
  const UnknownFailure([this.code]);

  /// Код ошибки сервера, без текста сообщения.
  final String? code;
}
