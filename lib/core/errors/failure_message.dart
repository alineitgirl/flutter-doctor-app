import '../../l10n/app_localizations.dart';
import 'failure.dart';

/// Понятный пользователю текст ошибки.
String failureMessage(AppLocalizations l10n, Object error) => switch (error) {
  NetworkFailure() => l10n.errorNetwork,
  InvalidCredentialsFailure() => l10n.authErrorInvalidCredentials,
  EmailTakenFailure() => l10n.authErrorEmailTaken,
  _ => l10n.authErrorUnknown,
};
