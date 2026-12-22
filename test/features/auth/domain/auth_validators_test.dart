import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/auth/domain/auth_validators.dart';

void main() {
  test('email format', () {
    expect(isValidEmail('anna@example.com'), isTrue);
    expect(isValidEmail('  anna@example.com '), isTrue);
    expect(isValidEmail('anna@example'), isFalse);
    expect(isValidEmail('anna example.com'), isFalse);
    expect(isValidEmail(''), isFalse);
  });

  test('password has at least $minPasswordLength characters', () {
    expect(isValidPassword('1234567'), isFalse);
    expect(isValidPassword('12345678'), isTrue);
  });
}
