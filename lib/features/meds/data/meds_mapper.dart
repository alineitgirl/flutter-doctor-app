import '../../../core/supabase/pg_types.dart';
import '../domain/dose_time.dart';
import '../domain/intake_mark.dart';
import '../domain/medication.dart';

const medicationColumns =
    'id, name, dosage, instruction, times, start_date, duration_days';
const intakeMarkColumns = 'medication_id, date, time';

/// `time` («09:00:00» или «09:00») → [DoseTime].
DoseTime parsePgTime(Object? value) {
  final parts = (value! as String).split(':');
  return DoseTime(int.parse(parts[0]), int.parse(parts[1]));
}

/// [DoseTime] → «09:00».
String formatPgTime(DoseTime time) => time.label;

Medication medicationFromRow(Map<String, dynamic> row) => Medication(
  id: row['id'] as String,
  name: row['name'] as String,
  dosage: row['dosage'] as String,
  instruction: row['instruction'] as String?,
  times: [for (final t in row['times'] as List) parsePgTime(t)]..sort(),
  startDate: parsePgDate(row['start_date']),
  durationDays: row['duration_days'] as int?,
);

Map<String, dynamic> medicationDraftToRow(MedicationDraft d) => {
  'name': d.name,
  'dosage': d.dosage,
  'instruction': d.instruction,
  'times': [
    for (final t in [...d.times]..sort()) formatPgTime(t),
  ],
  'start_date': formatPgDate(d.startDate),
  'duration_days': d.durationDays,
};

IntakeMark intakeMarkFromRow(Map<String, dynamic> row) => IntakeMark(
  medicationId: row['medication_id'] as String,
  date: parsePgDate(row['date']),
  time: parsePgTime(row['time']),
);

Map<String, Object> intakeMarkToRow({
  required String medicationId,
  required DateTime date,
  required DoseTime time,
}) => {
  'medication_id': medicationId,
  'date': formatPgDate(date),
  'time': formatPgTime(time),
};
