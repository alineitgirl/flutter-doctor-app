import '../../../core/supabase/pg_types.dart';
import '../domain/visit.dart';

const visitColumns =
    'id, date, rule_id, specialty, doctor, clinic, conclusion, '
    'visit_attachments(file_name)';

Visit visitFromRow(Map<String, dynamic> row) => Visit(
  id: row['id'] as String,
  date: parsePgDate(row['date']),
  ruleId: row['rule_id'] as String?,
  specialty: row['specialty'] as String,
  doctor: row['doctor'] as String?,
  clinic: row['clinic'] as String?,
  conclusion: row['conclusion'] as String?,
  attachments: [
    for (final a in (row['visit_attachments'] as List?) ?? const [])
      (a as Map<String, dynamic>)['file_name'] as String,
  ],
);

/// Поля визита для insert/update. Вложения хранятся в отдельной таблице.
Map<String, dynamic> visitToRow({
  required DateTime date,
  required String? ruleId,
  required String specialty,
  required String? doctor,
  required String? clinic,
  required String? conclusion,
}) => {
  'date': formatPgDate(date),
  'rule_id': ruleId,
  'specialty': specialty,
  'doctor': doctor,
  'clinic': clinic,
  'conclusion': conclusion,
};

Map<String, dynamic> visitDraftToRow(VisitDraft d) => visitToRow(
  date: d.date,
  ruleId: d.ruleId,
  specialty: d.specialty,
  doctor: d.doctor,
  clinic: d.clinic,
  conclusion: d.conclusion,
);

Map<String, dynamic> visitUpdateToRow(Visit v) => visitToRow(
  date: v.date,
  ruleId: v.ruleId,
  specialty: v.specialty,
  doctor: v.doctor,
  clinic: v.clinic,
  conclusion: v.conclusion,
);
