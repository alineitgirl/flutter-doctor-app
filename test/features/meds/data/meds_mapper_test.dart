import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/meds/data/meds_mapper.dart';
import 'package:health_app/features/meds/domain/dose_time.dart';
import 'package:health_app/features/meds/domain/intake_mark.dart';
import 'package:health_app/features/meds/domain/medication.dart';

void main() {
  test('postgres time to DoseTime and back', () {
    expect(parsePgTime('09:00:00'), const DoseTime(9, 0));
    expect(parsePgTime('21:30'), const DoseTime(21, 30));
    expect(formatPgTime(const DoseTime(7, 5)), '07:05');
  });

  test('medication from row sorts times', () {
    expect(
      medicationFromRow({
        'id': 'm1',
        'name': 'Магний B6',
        'dosage': '2 таблетки',
        'instruction': null,
        'times': ['21:00:00', '09:00:00'],
        'start_date': '2026-12-10',
        'duration_days': 14,
      }),
      Medication(
        id: 'm1',
        name: 'Магний B6',
        dosage: '2 таблетки',
        times: const [DoseTime(9, 0), DoseTime(21, 0)],
        startDate: DateTime.utc(2026, 12, 10),
        durationDays: 14,
      ),
    );
  });

  test('draft to row', () {
    expect(
      medicationDraftToRow(
        MedicationDraft(
          name: 'Омега-3',
          dosage: '1 капсула',
          instruction: 'с обедом',
          times: const [DoseTime(14, 0), DoseTime(8, 0)],
          startDate: DateTime.utc(2026, 12, 17),
        ),
      ),
      {
        'name': 'Омега-3',
        'dosage': '1 капсула',
        'instruction': 'с обедом',
        'times': ['08:00', '14:00'],
        'start_date': '2026-12-17',
        'duration_days': null,
      },
    );
  });

  test('intake mark round trip', () {
    final row = intakeMarkToRow(
      medicationId: 'm1',
      date: DateTime.utc(2026, 12, 17),
      time: const DoseTime(9, 0),
    );
    expect(row, {'medication_id': 'm1', 'date': '2026-12-17', 'time': '09:00'});
    expect(
      intakeMarkFromRow({...row, 'time': '09:00:00'}),
      IntakeMark(
        medicationId: 'm1',
        date: DateTime.utc(2026, 12, 17),
        time: const DoseTime(9, 0),
      ),
    );
  });
}
