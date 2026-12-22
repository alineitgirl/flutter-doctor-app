import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/plan/data/plan_mapper.dart';
import 'package:health_app/features/plan/domain/checkup_rule.dart';

void main() {
  test('checkup rule from row', () {
    expect(
      checkupRuleFromRow({
        'id': 'dentist',
        'title': 'Стоматолог',
        'icon_key': 'tooth',
        'interval_months': 6,
      }),
      const CheckupRule(
        id: 'dentist',
        title: 'Стоматолог',
        iconKey: 'tooth',
        intervalMonths: 6,
      ),
    );
  });
}
