import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_guard.dart';
import '../domain/visit.dart';
import '../domain/visits_repository.dart';
import 'visit_mapper.dart';

/// Визиты пользователя; RLS отдаёт только его строки, `user_id`
/// проставляется на сервере (`default auth.uid()`).
class SupabaseVisitsRepository implements VisitsRepository {
  SupabaseVisitsRepository(this._client);

  final SupabaseClient _client;

  SupabaseQueryBuilder get _table => _client.from('visits');

  @override
  Future<List<Visit>> visits() => guardSupabase(() async {
    final rows = await _table.select(visitColumns).order('date');
    return rows.map(visitFromRow).toList();
  });

  // Файлы вложений появятся вместе с загрузкой в Storage; пока черновик
  // сохраняется без них.
  @override
  Future<Visit> add(VisitDraft draft) => guardSupabase(() async {
    final row = await _table
        .insert(visitDraftToRow(draft))
        .select(visitColumns)
        .single();
    return visitFromRow(row);
  });

  @override
  Future<Visit> update(Visit visit) => guardSupabase(() async {
    final row = await _table
        .update(visitUpdateToRow(visit))
        .eq('id', visit.id)
        .select(visitColumns)
        .single();
    return visitFromRow(row);
  });

  @override
  Future<void> delete(String id) =>
      guardSupabase(() => _table.delete().eq('id', id));
}
