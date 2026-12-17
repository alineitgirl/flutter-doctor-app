import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/plan/domain/checkup_record.dart';
import 'package:health_app/features/plan/domain/checkup_rule.dart';
import 'package:health_app/features/plan/domain/date_utils.dart';
import 'package:health_app/features/plan/domain/plan_calculator.dart';
import 'package:health_app/features/plan/domain/plan_status.dart';

CheckupRule rule(String id, {int months = 12}) =>
    CheckupRule(id: id, title: id, iconKey: id, intervalMonths: months);

void main() {
  final today = DateTime.utc(2026, 6, 15);

  PlanStatus statusFor(DateTime? last, {int months = 12}) {
    final plan = buildPlan(
      [rule('r', months: months)],
      [CheckupRecord(ruleId: 'r', lastDoneAt: last)],
      today: today,
    );
    return plan.items.single.status;
  }

  group('addMonths', () {
    test('clamps day to end of shorter month', () {
      expect(
        addMonths(DateTime.utc(2026, 1, 31), 1),
        DateTime.utc(2026, 2, 28),
      );
      expect(
        addMonths(DateTime.utc(2028, 1, 31), 1),
        DateTime.utc(2028, 2, 29),
      );
    });

    test('crosses year boundaries in both directions', () {
      expect(
        addMonths(DateTime.utc(2026, 11, 10), 3),
        DateTime.utc(2027, 2, 10),
      );
      expect(
        addMonths(DateTime.utc(2026, 2, 10), -3),
        DateTime.utc(2025, 11, 10),
      );
    });
  });

  group('fullMonthsBetween', () {
    test('counts only complete months', () {
      expect(fullMonthsBetween(DateTime.utc(2025, 4, 20), today), 13);
      expect(fullMonthsBetween(DateTime.utc(2025, 4, 15), today), 14);
      expect(fullMonthsBetween(today, DateTime.utc(2026, 1, 1)), 0);
    });
  });

  group('status', () {
    test('no visits at all is overdue', () {
      expect(statusFor(null), PlanStatus.overdue);
    });

    test('due date in the past is overdue', () {
      expect(statusFor(DateTime.utc(2025, 6, 14)), PlanStatus.overdue);
    });

    test('due exactly today is soon', () {
      expect(statusFor(DateTime.utc(2025, 6, 15)), PlanStatus.soon);
    });

    test('due in 30 days is soon, in 31 days is ok', () {
      // 15.06 + 30 дней = 15.07; визит годом раньше.
      expect(statusFor(DateTime.utc(2025, 7, 15)), PlanStatus.soon);
      expect(statusFor(DateTime.utc(2025, 7, 16)), PlanStatus.ok);
    });

    test('respects rule interval', () {
      final last = DateTime.utc(2026, 1, 1);
      expect(statusFor(last, months: 6), PlanStatus.soon); // 01.07
      expect(statusFor(last, months: 3), PlanStatus.overdue); // 01.04
      expect(statusFor(last), PlanStatus.ok); // 01.01.2027
    });

    test('ignores time of day', () {
      final plan = buildPlan(
        [rule('r')],
        [
          CheckupRecord(
            ruleId: 'r',
            lastDoneAt: DateTime.utc(2025, 6, 15, 23, 59),
          ),
        ],
        today: DateTime(2026, 6, 15, 0, 1),
      );
      expect(plan.items.single.daysUntilDue, 0);
    });
  });

  group('overview', () {
    test('empty plan has zero care index', () {
      final plan = buildPlan([], [], today: today);
      expect(plan.total, 0);
      expect(plan.careIndex, 0);
    });

    test('care index is rounded share of ok items', () {
      final rules = [for (var i = 0; i < 11; i++) rule('r$i')];
      final records = [
        for (var i = 0; i < 9; i++)
          CheckupRecord(ruleId: 'r$i', lastDoneAt: DateTime.utc(2026, 1, 1)),
      ];
      final plan = buildPlan(rules, records, today: today);
      expect(plan.okCount, 9);
      expect(plan.total, 11);
      expect(plan.careIndex, 82);
    });

    test('sorts by status, then no-visit first, then due date', () {
      final plan = buildPlan(
        [
          rule('ok-late'),
          rule('ok-early'),
          rule('never'),
          rule('overdue'),
          rule('soon'),
        ],
        [
          CheckupRecord(
            ruleId: 'ok-late',
            lastDoneAt: DateTime.utc(2026, 5, 1),
          ),
          CheckupRecord(
            ruleId: 'ok-early',
            lastDoneAt: DateTime.utc(2026, 1, 1),
          ),
          CheckupRecord(
            ruleId: 'overdue',
            lastDoneAt: DateTime.utc(2024, 1, 1),
          ),
          CheckupRecord(ruleId: 'soon', lastDoneAt: DateTime.utc(2025, 7, 1)),
        ],
        today: today,
      );
      expect(plan.items.map((i) => i.rule.id), [
        'never',
        'overdue',
        'soon',
        'ok-early',
        'ok-late',
      ]);
    });
  });
}
