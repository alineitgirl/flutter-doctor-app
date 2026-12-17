import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/core/utils/greeting.dart';

void main() {
  GreetingPeriod at(int hour, int minute) =>
      greetingPeriod(DateTime(2026, 12, 17, hour, minute));

  test('period boundaries', () {
    expect(at(4, 59), GreetingPeriod.night);
    expect(at(5, 0), GreetingPeriod.morning);
    expect(at(11, 59), GreetingPeriod.morning);
    expect(at(12, 0), GreetingPeriod.day);
    expect(at(16, 59), GreetingPeriod.day);
    expect(at(17, 0), GreetingPeriod.evening);
    expect(at(22, 59), GreetingPeriod.evening);
    expect(at(23, 0), GreetingPeriod.night);
  });
}
