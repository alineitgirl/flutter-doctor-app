import '../../../core/supabase/pg_types.dart';
import '../domain/visit.dart';
import '../domain/visit_attachment.dart';

const attachmentColumns = 'id, file_name, storage_path';

const visitColumns =
    'id, date, rule_id, specialty, doctor, clinic, conclusion, remind_next, '
    'visit_attachments($attachmentColumns)';

VisitAttachment attachmentFromRow(Map<String, dynamic> row) => VisitAttachment(
  id: row['id'] as String,
  fileName: row['file_name'] as String,
  storagePath: row['storage_path'] as String,
);

Visit visitFromRow(Map<String, dynamic> row) => Visit(
  id: row['id'] as String,
  date: parsePgDate(row['date']),
  ruleId: row['rule_id'] as String?,
  specialty: row['specialty'] as String,
  doctor: row['doctor'] as String?,
  clinic: row['clinic'] as String?,
  conclusion: row['conclusion'] as String?,
  remindNext: row['remind_next'] as bool? ?? true,
  attachments: [
    for (final a in (row['visit_attachments'] as List?) ?? const [])
      attachmentFromRow(a as Map<String, dynamic>),
  ],
);

/// Путь файла в бакете: первая папка — владелец (так требуют политики
/// Storage и check-ограничение таблицы), вторая — визит. Имя файла —
/// случайный id, чтобы не зависеть от кириллицы и пробелов в исходном имени.
String attachmentStoragePath({
  required String userId,
  required String visitId,
  required String attachmentId,
  required String fileName,
}) {
  final ext = attachmentExtension(fileName);
  return '$userId/$visitId/$attachmentId${ext.isEmpty ? '' : '.$ext'}';
}

/// Поля визита для insert/update. Вложения хранятся в отдельной таблице.
Map<String, dynamic> visitToRow({
  required DateTime date,
  required String? ruleId,
  required String specialty,
  required String? doctor,
  required String? clinic,
  required String? conclusion,
  required bool remindNext,
}) => {
  'date': formatPgDate(date),
  'rule_id': ruleId,
  'specialty': specialty,
  'doctor': doctor,
  'clinic': clinic,
  'conclusion': conclusion,
  'remind_next': remindNext,
};

Map<String, dynamic> visitDraftToRow(VisitDraft d) => visitToRow(
  date: d.date,
  ruleId: d.ruleId,
  specialty: d.specialty,
  doctor: d.doctor,
  clinic: d.clinic,
  conclusion: d.conclusion,
  remindNext: d.remindNext,
);

Map<String, dynamic> visitUpdateToRow(Visit v) => visitToRow(
  date: v.date,
  ruleId: v.ruleId,
  specialty: v.specialty,
  doctor: v.doctor,
  clinic: v.clinic,
  conclusion: v.conclusion,
  remindNext: v.remindNext,
);
