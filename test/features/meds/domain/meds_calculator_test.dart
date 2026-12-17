import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/meds/domain/dose_time.dart';
import 'package:health_app/features/meds/domain/intake_mark.dart';
import 'package:health_app/features/meds/domain/medication.dart';
import 'package:health_app/features/meds/domain/meds_calculator.dart';

Medication med(
  String id, {
  List<DoseTime> times = const [DoseTime(9, 0)],
  DateTime? start,
  int? duration,
}) => Medication(
  id: id,
  name: id,
  dosage: '1',
  times: times,
  startDate: start ?? DateTime.utc(2026, 6, 1),
  durationDays: duration,
);

void main() {
  final day = DateTime.utc(2026, 6, 15);

  group('isActiveOn', () {
    test('course is active from start for duration days', () {
      final m = med('m', start: DateTime.utc(2026, 6, 10), duration: 5);
      expect(isActiveOn(m, DateTime.utc(2026, 6, 9)), isFalse);
      expect(isActiveOn(m, DateTime.utc(2026, 6, 10)), isTrue);
      expect(isActiveOn(m, DateTime.utc(2026, 6, 14)), isTrue);
      expect(isActiveOn(m, DateTime.utc(2026, 6, 15)), isFalse);
    });

    test('permanent medication never ends', () {
      expect(isActiveOn(med('m'), DateTime.utc(2030, 1, 1)), isTrue);
    });

    test('ignores time of day', () {
      final m = med('m', start: DateTime.utc(2026, 6, 15));
      expect(isActiveOn(m, DateTime(2026, 6, 15, 23, 30)), isTrue);
    });
  });

  group('dosesForDay', () {
    test('sorts by time then name and marks taken doses', () {
      final meds = [
        med('b', times: const [DoseTime(21, 0), DoseTime(9, 0)]),
        med('a', times: const [DoseTime(9, 0)]),
        med('ended', start: DateTime.utc(2026, 1, 1), duration: 10),
      ];
      final marks = [
        IntakeMark(medicationId: 'b', date: day, time: const DoseTime(9, 0)),
        IntakeMark(
          medicationId: 'a',
          date: day.subtract(const Duration(days: 1)),
          time: const DoseTime(9, 0),
        ),
      ];

      final slots = dosesForDay(meds, marks, day);

      expect(
        slots.map((s) => '${s.medication.id} ${s.time.label} ${s.taken}'),
        ['a 09:00 false', 'b 09:00 true', 'b 21:00 false'],
      );
    });
  });

  group('courseProgress', () {
    test('matches mockup: 18 of 30 days', () {
      final m = med(
        'm',
        start: day.subtract(const Duration(days: 18)),
        duration: 30,
      );
      final p = courseProgress(m, day)!;
      expect(p.elapsedDays, 18);
      expect(p.remainingDays, 12);
      expect(p.fraction, closeTo(0.6, 1e-9));
    });

    test('is clamped before start and after end', () {
      final m = med('m', start: day, duration: 10);
      expect(
        courseProgress(m, day.subtract(const Duration(days: 3)))!.fraction,
        0,
      );
      final after = courseProgress(m, day.add(const Duration(days: 40)))!;
      expect(after.remainingDays, 0);
      expect(after.fraction, 1);
    });

    test('is null for permanent medication', () {
      expect(courseProgress(med('m'), day), isNull);
    });
  });

  group('nextDose', () {
    final meds = [
      med('morning', times: const [DoseTime(9, 0)]),
      med('evening', times: const [DoseTime(21, 0)]),
    ];

    test('returns next untaken dose later today', () {
      final slot = nextDose(meds, const [], DateTime(2026, 6, 15, 12, 0))!;
      expect(slot.medication.id, 'evening');
      expect(slot.date, DateTime.utc(2026, 6, 15));
    });

    test('skips taken doses and falls back to tomorrow', () {
      final marks = [
        IntakeMark(
          medicationId: 'evening',
          date: day,
          time: const DoseTime(21, 0),
        ),
      ];
      final slot = nextDose(meds, marks, DateTime(2026, 6, 15, 12, 0))!;
      expect(slot.medication.id, 'morning');
      expect(slot.date, DateTime.utc(2026, 6, 16));
    });

    test('dose at exactly now still counts', () {
      final slot = nextDose(meds, const [], DateTime(2026, 6, 15, 9, 0))!;
      expect(slot.medication.id, 'morning');
      expect(slot.date, DateTime.utc(2026, 6, 15));
    });

    test('is null without medications', () {
      expect(nextDose(const [], const [], DateTime(2026, 6, 15)), isNull);
    });
  });
}
