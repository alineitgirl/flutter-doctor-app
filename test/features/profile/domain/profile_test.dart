import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/profile/domain/profile.dart';

void main() {
  test('display name and initial', () {
    const anna = Profile(id: '1', email: 'anna@example.com', fullName: 'анна');
    expect(anna.displayName, 'анна');
    expect(anna.initial, 'А');

    const noName = Profile(id: '2', email: 'maria@example.com', fullName: '  ');
    expect(noName.displayName, 'maria@example.com');
    expect(noName.initial, 'M');
  });
}
