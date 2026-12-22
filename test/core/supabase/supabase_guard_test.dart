import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/core/errors/failure.dart';
import 'package:health_app/core/supabase/pg_types.dart';
import 'package:health_app/core/supabase/supabase_guard.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  group('guardSupabase', () {
    Future<void> fails(Object error) => guardSupabase(() async => throw error);

    test('returns the result', () async {
      expect(await guardSupabase(() async => 42), 42);
    });

    test('maps auth errors by code', () async {
      await expectLater(
        fails(const AuthApiException('x', code: 'invalid_credentials')),
        throwsA(isA<InvalidCredentialsFailure>()),
      );
      await expectLater(
        fails(const AuthApiException('x', code: 'user_already_exists')),
        throwsA(isA<EmailTakenFailure>()),
      );
      await expectLater(
        fails(AuthRetryableFetchException()),
        throwsA(isA<NetworkFailure>()),
      );
    });

    test('server errors keep only the code', () async {
      await expectLater(
        fails(const PostgrestException(message: 'secret', code: '42501')),
        throwsA(isA<UnknownFailure>().having((f) => f.code, 'code', '42501')),
      );
    });

    test('transport errors become NetworkFailure', () async {
      await expectLater(
        fails(const SocketException('no route')),
        throwsA(isA<NetworkFailure>()),
      );
    });
  });

  group('pg types', () {
    test('date round trip', () {
      final d = parsePgDate('2026-03-07');
      expect(d, DateTime.utc(2026, 3, 7));
      expect(formatPgDate(d), '2026-03-07');
    });

    test('numeric accepts numbers and strings', () {
      expect(parsePgNumeric(14), 14.0);
      expect(parsePgNumeric('5.1'), 5.1);
      expect(parsePgNumericOrNull(null), isNull);
    });
  });
}
