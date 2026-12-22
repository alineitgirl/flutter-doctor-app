import 'dart:typed_data';

import 'visit.dart';
import 'visit_attachment.dart';

abstract interface class VisitsRepository {
  Future<List<Visit>> visits();

  Future<Visit> add(VisitDraft draft);

  /// Обновляет поля визита; вложения меняются отдельными методами.
  Future<Visit> update(Visit visit);

  /// Удаляет визит вместе с его файлами.
  Future<void> delete(String id);

  Future<VisitAttachment> addAttachment(String visitId, AttachmentUpload file);

  Future<void> deleteAttachment(VisitAttachment attachment);

  Future<Uint8List> downloadAttachment(VisitAttachment attachment);
}
