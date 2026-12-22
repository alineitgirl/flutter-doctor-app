import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/core/utils/date_utils.dart';
import 'package:health_app/features/meds/domain/dose_time.dart';
import 'package:health_app/features/meds/domain/intake_mark.dart';
import 'package:health_app/features/meds/domain/medication.dart';
import 'package:health_app/features/plan/domain/checkup_rule.dart';
import 'package:health_app/features/plan/domain/plan_item.dart';
import 'package:health_app/features/plan/domain/plan_status.dart';
import 'package:health_app/features/reminders/domain/reminder.dart';
import 'package:health_app/features/reminders/domain/reminders_calculator.dart';
import 'package:health_app/features/visits/domain/visit.dart';

void main() {
  final now = DateTime(2026, 12, 17, 12);
  final today = dateOnly(now);

  Medication med({
    String id = 'd3',
    List<DoseTime> times = const [DoseTime(9, 0), DoseTime(21, 0)],
    int daysAgo = 0,
    int? durationDays,
  }) => Medication(
    id: id,
    name: 'Витамин D3',
    dosage: '1 капсула',
    times: times,
    startDate: today.subtract(Duration(days: daysAgo)),
    durationDays: durationDays,
  );

  const rule = CheckupRule(
    id: 'eye',
    title: 'Окулист',
    iconKey: 'eye',
    intervalMonths: 12,
  );

  PlanItem item(DateTime due) =>
      PlanItem(rule: rule, status: PlanStatus.ok, nextDue: due);

  List<Reminder> build({
    List<Medication> meds = const [],
    List<IntakeMark> marks = const [],
    List<PlanItem> plan = const [],
    List<Visit> visits = const [],
  }) => buildReminders(
    meds: meds,
    marks: marks,
    planItems: plan,
    visits: visits,
    now: now,
  );

  List<(DateTime, CheckupStage)> checkups(List<Reminder> rs) => [
    for (final r in rs)
      if (r.subject case CheckupReminder(:final stage)) (r.at, stage),
  ];

  group('doses', () {
    test('every future dose within 14 days, past ones skipped', () {
      final rs = build(meds: [med()]);
      // Сегодня 9:00 уже прошло: 21:00 сегодня + 13 дней по 2 дозы.
      expect(rs, hasLength(1 + 13 * 2));
      expect(rs.first.at, DateTime(2026, 12, 17, 21));
      expect(rs.last.at, DateTime(2026, 12, 30, 21));
      expect(rs.every((r) => r.at.isAfter(now)), isTrue);
    });

    test('a dose marked as taken in advance is not reminded', () {
      final rs = build(
        meds: [med()],
        marks: [
          IntakeMark(
            medicationId: 'd3',
            date: today,
            time: const DoseTime(21, 0),
          ),
        ],
      );
      expect(rs.first.at, DateTime(2026, 12, 18, 9));
    });

    test('course ends, future course starts later', () {
      final ending = build(meds: [med(daysAgo: 8, durationDays: 10)]);
      // Дни курса: сегодня и завтра.
      expect(ending.last.at, DateTime(2026, 12, 18, 21));

      final future = build(
        meds: [
          med(times: const [DoseTime(8, 0)])
              .copyWith(startDate: today.add(const Duration(days: 20))),
        ],
      );
      expect(future, isEmpty);
    });

    test('subject carries name, dosage and time', () {
      final subject = build(meds: [med()]).first.subject as DoseReminder;
      expect(subject.medicationName, 'Витамин D3');
      expect(subject.dosage, '1 капсула');
      expect(subject.time, const DoseTime(21, 0));
    });
  });

  group('checkups', () {
    test('a month before the due date, at 10:00', () {
      final due = today.add(const Duration(days: 35));
      expect(checkups(build(plan: [item(due)])), [
        (DateTime(2026, 12, 22, 10), CheckupStage.soon),
      ]);
    });

    test('on the due date', () {
      final due = today.add(const Duration(days: 3));
      // Плюс «срок прошёл» через неделю: снимется, если визит запишут раньше.
      expect(checkups(build(plan: [item(due)])), [
        (DateTime(2026, 12, 20, 10), CheckupStage.due),
        (DateTime(2026, 12, 27, 10), CheckupStage.overdue),
      ]);
    });

    test('due today after 10:00 is not reminded again today', () {
      // 10:00 сегодня уже прошло; следующее — через неделю, окно до 31.12.
      expect(checkups(build(plan: [item(today)])), [
        (DateTime(2026, 12, 24, 10), CheckupStage.overdue),
      ]);
    });

    test('overdue: weekly, counted from the due date', () {
      final due = today.subtract(const Duration(days: 10));
      expect(checkups(build(plan: [item(due)])), [
        (DateTime(2026, 12, 21, 10), CheckupStage.overdue),
        (DateTime(2026, 12, 28, 10), CheckupStage.overdue),
      ]);
    });

    test('no visits — no due date — no reminders', () {
      const noDue = PlanItem(rule: rule, status: PlanStatus.overdue);
      expect(build(plan: [noDue]), isEmpty);
    });

    test('latest visit with reminder off mutes the rule', () {
      final due = today.add(const Duration(days: 3));
      Visit visit(int daysAgo, {required bool remind}) => Visit(
        id: 'v$daysAgo',
        date: today.subtract(Duration(days: daysAgo)),
        ruleId: 'eye',
        specialty: 'Окулист',
        remindNext: remind,
      );

      expect(
        build(
          plan: [item(due)],
          visits: [visit(400, remind: true), visit(362, remind: false)],
        ),
        isEmpty,
      );
      // Решает последний визит.
      expect(
        build(
          plan: [item(due)],
          visits: [visit(400, remind: false), visit(362, remind: true)],
        ),
        hasLength(2),
      );
    });
  });

  test('result is sorted and ids are unique and stable', () {
    final rs = build(
      meds: [
        med(),
        med(id: 'omega', times: const [DoseTime(14, 0)]),
      ],
      plan: [item(today.subtract(const Duration(days: 10)))],
    );
    final times = rs.map((r) => r.at).toList();
    expect(times, [...times]..sort());
    expect(rs.map((r) => r.id).toSet(), hasLength(rs.length));
    expect(
      reminderId('dose', 'd3', DateTime(2026, 12, 18, 9)),
      reminderId('dose', 'd3', DateTime(2026, 12, 18, 9)),
    );
    expect(rs.every((r) => r.id >= 0 && r.id <= 0x7fffffff), isTrue);
  });
}
