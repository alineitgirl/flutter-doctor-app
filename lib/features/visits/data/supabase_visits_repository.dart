import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/errors/failure.dart';
import '../../../core/supabase/supabase_guard.dart';
import '../../../core/utils/uuid.dart';
import '../domain/visit.dart';
import '../domain/visit_attachment.dart';
import '../domain/visits_repository.dart';
import 'visit_mapper.dart';

/// Визиты пользователя; RLS отдаёт только его строки, `user_id`
/// проставляется на сервере (`default auth.uid()`).
///
/// Файлы лежат в приватном бакете `visit-files` по пути
/// `<user_id>/<visit_id>/<attachment_id>.<ext>`; запись о файле — в таблице
/// `visit_attachments`.
class SupabaseVisitsRepository implements VisitsRepository {
  SupabaseVisitsRepository(this._client);

  static const bucket = 'visit-files';

  final SupabaseClient _client;

  SupabaseQueryBuilder get _visits => _client.from('visits');
  SupabaseQueryBuilder get _attachments => _client.from('visit_attachments');
  StorageFileApi get _files => _client.storage.from(bucket);

  @override
  Future<List<Visit>> visits() => guardSupabase(() async {
    final rows = await _visits
        .select(visitColumns)
        .order('date')
        .order('created_at', referencedTable: 'visit_attachments');
    return rows.map(visitFromRow).toList();
  });

  @override
  Future<Visit> add(VisitDraft draft) => guardSupabase(() async {
    final row = await _visits
        .insert(visitDraftToRow(draft))
        .select(visitColumns)
        .single();
    return visitFromRow(row);
  });

  @override
  Future<Visit> update(Visit visit) => guardSupabase(() async {
    final row = await _visits
        .update(visitUpdateToRow(visit))
        .eq('id', visit.id)
        .select(visitColumns)
        .order('created_at', referencedTable: 'visit_attachments')
        .single();
    return visitFromRow(row);
  });

  @override
  Future<void> delete(String id) => guardSupabase(() async {
    // Записи о файлах удалятся каскадом, а сами файлы — только явно:
    // база не может удалять объекты Storage.
    final rows = await _attachments.select('storage_path').eq('visit_id', id);
    await _visits.delete().eq('id', id);
    await _removeFiles([for (final r in rows) r['storage_path'] as String]);
  });

  @override
  Future<VisitAttachment> addAttachment(
    String visitId,
    AttachmentUpload file,
  ) => guardSupabase(() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) throw const UnknownFailure('not_signed_in');

    final id = uuidV4();
    final path = attachmentStoragePath(
      userId: userId,
      visitId: visitId,
      attachmentId: id,
      fileName: file.fileName,
    );

    await _files.uploadBinary(
      path,
      file.bytes,
      fileOptions: FileOptions(contentType: file.mimeType),
    );
    try {
      final row = await _attachments
          .insert({
            'id': id,
            'visit_id': visitId,
            'storage_path': path,
            'file_name': file.fileName,
          })
          .select(attachmentColumns)
          .single();
      return attachmentFromRow(row);
    } catch (_) {
      // Без записи в таблице файл никто не увидит и не удалит.
      await _removeFiles([path]);
      rethrow;
    }
  });

  @override
  Future<void> deleteAttachment(VisitAttachment attachment) =>
      guardSupabase(() async {
        await _attachments.delete().eq('id', attachment.id);
        await _removeFiles([attachment.storagePath]);
      });

  @override
  Future<Uint8List> downloadAttachment(VisitAttachment attachment) =>
      guardSupabase(() => _files.download(attachment.storagePath));

  /// Удаление файлов после удаления записей. Ошибку не пробрасываем:
  /// запись уже удалена, а осиротевший файл в папке пользователя удалится
  /// вместе с аккаунтом.
  Future<void> _removeFiles(List<String> paths) async {
    if (paths.isEmpty) return;
    try {
      await _files.remove(paths);
    } on Exception {
      // Намеренно без лога: в пути есть id пользователя.
    }
  }
}
