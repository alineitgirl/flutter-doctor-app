import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/core/utils/uuid.dart';

void main() {
  test('uuid v4 format and uniqueness', () {
    final pattern = RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
    );
    final ids = List.generate(100, (_) => uuidV4());
    expect(ids.every(pattern.hasMatch), isTrue);
    expect(ids.toSet(), hasLength(100));
  });
}
