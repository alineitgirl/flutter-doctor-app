import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/pg_types.dart';
import '../../../core/supabase/supabase_guard.dart';
import '../domain/dose_time.dart';
import '../domain/intake_mark.dart';
import '../domain/medication.dart';
import '../domain/meds_repository.dart';
import 'meds_mapper.dart';

class SupabaseMedsRepository implements MedsRepository {
  SupabaseMedsRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<List<Medication>> medications() => guardSupabase(() async {
    final rows = await _client
        .from('medications')
        .select(medicationColumns)
        .order('created_at');
    return rows.map(medicationFromRow).toList();
  });

  @override
  Future<List<IntakeMark>> marks({
    required DateTime from,
    required DateTime to,
  }) => guardSupabase(() async {
    final rows = await _client
        .from('intake_marks')
        .select(intakeMarkColumns)
        .gte('date', formatPgDate(from))
        .lte('date', formatPgDate(to));
    return rows.map(intakeMarkFromRow).toList();
  });

  @override
  Future<Medication> addMedication(MedicationDraft draft) =>
      guardSupabase(() async {
        final row = await _client
            .from('medications')
            .insert(medicationDraftToRow(draft))
            .select(medicationColumns)
            .single();
        return medicationFromRow(row);
      });

  @override
  Future<void> setTaken({
    required String medicationId,
    required DateTime date,
    required DoseTime time,
    required bool taken,
  }) => guardSupabase(() async {
    final mark = intakeMarkToRow(
      medicationId: medicationId,
      date: date,
      time: time,
    );
    final table = _client.from('intake_marks');
    if (taken) {
      // Повторная отметка той же дозы — не ошибка.
      await table.upsert(
        mark,
        onConflict: 'medication_id,date,time',
        ignoreDuplicates: true,
      );
    } else {
      await table.delete().match(mark);
    }
  });
}
