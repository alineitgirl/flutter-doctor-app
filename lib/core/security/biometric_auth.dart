import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'biometric_auth.g.dart';

/// Подтверждение личности отпечатком или лицом (с запасным PIN устройства).
abstract interface class BiometricAuth {
  /// Есть ли на устройстве хотя бы один настроенный биометрический способ.
  Future<bool> isAvailable();

  /// `true`, если пользователь подтвердил; отмена и ошибки — `false`.
  Future<bool> authenticate({
    required String reason,
    required String title,
    required String cancel,
  });
}

@Riverpod(keepAlive: true)
BiometricAuth biometricAuth(Ref ref) => LocalBiometricAuth();

class LocalBiometricAuth implements BiometricAuth {
  final _auth = LocalAuthentication();

  @override
  Future<bool> isAvailable() async {
    try {
      return await _auth.canCheckBiometrics &&
          (await _auth.getAvailableBiometrics()).isNotEmpty;
    } on Exception {
      return false;
    }
  }

  @override
  Future<bool> authenticate({
    required String reason,
    required String title,
    required String cancel,
  }) async {
    try {
      return await _auth.authenticate(
        localizedReason: reason,
        persistAcrossBackgrounding: true,
        authMessages: [
          AndroidAuthMessages(signInTitle: title, cancelButton: cancel),
        ],
      );
    } on Exception {
      // Отмена, блокировка после неудачных попыток, нет оборудования.
      return false;
    }
  }
}
