import 'package:supabase_flutter/supabase_flutter.dart';

import '../errors/failure.dart';

/// Выполняет запрос к Supabase и переводит исключения SDK в [Failure].
///
/// Ответы сервера (PostgREST, Auth) становятся [UnknownFailure] с кодом;
/// всё остальное — сбой транспорта (нет сети, таймаут, TLS) —
/// [NetworkFailure]. Тексты исключений не пробрасываются и не логируются.
Future<T> guardSupabase<T>(Future<T> Function() body) async {
  try {
    return await body();
  } on Failure {
    rethrow;
  } on AuthRetryableFetchException {
    throw const NetworkFailure();
  } on AuthException catch (e) {
    throw switch (e.code) {
      'invalid_credentials' => const InvalidCredentialsFailure(),
      'user_already_exists' || 'email_exists' => const EmailTakenFailure(),
      _ => UnknownFailure(e.code),
    };
  } on PostgrestException catch (e) {
    throw UnknownFailure(e.code);
  } on StorageException catch (e) {
    throw e.statusCode == '404'
        ? const NotFoundFailure()
        : UnknownFailure(e.statusCode);
  } on Exception {
    throw const NetworkFailure();
  }
}
