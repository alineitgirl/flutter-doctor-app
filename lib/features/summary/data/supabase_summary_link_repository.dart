import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/errors/failure.dart';
import '../../../core/supabase/supabase_guard.dart';
import '../../../core/utils/uuid.dart';
import '../domain/summary_link.dart';

/// Сводка в приватном бакете `summaries/<user_id>/<uuid>.pdf` и подписанная
/// ссылка на неё. У пользователя одна активная сводка: прежняя удаляется.
class SupabaseSummaryLinkRepository implements SummaryLinkRepository {
  SupabaseSummaryLinkRepository(this._client);

  static const bucket = 'summaries';

  final SupabaseClient _client;

  StorageFileApi get _files => _client.storage.from(bucket);

  String get _userId {
    final id = _client.auth.currentUser?.id;
    if (id == null) throw const UnknownFailure('not_signed_in');
    return id;
  }

  @override
  Future<SummaryLink> create(Uint8List pdf, {required DateTime now}) =>
      guardSupabase(() async {
        final userId = _userId;
        await _removeAll(userId);

        final path = '$userId/${uuidV4()}.pdf';
        await _files.uploadBinary(
          path,
          pdf,
          fileOptions: const FileOptions(contentType: 'application/pdf'),
        );
        final url = await _files.createSignedUrl(
          path,
          summaryLinkLifetime.inSeconds,
        );
        return SummaryLink(
          url: Uri.parse(url),
          expiresAt: now.add(summaryLinkLifetime),
        );
      });

  @override
  Future<void> revoke() => guardSupabase(() => _removeAll(_userId));

  Future<void> _removeAll(String userId) async {
    final existing = await _files.list(path: userId);
    if (existing.isEmpty) return;
    await _files.remove([for (final f in existing) '$userId/${f.name}']);
  }
}
