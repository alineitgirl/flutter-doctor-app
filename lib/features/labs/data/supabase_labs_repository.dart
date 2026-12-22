import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_guard.dart';
import '../domain/lab_indicator.dart';
import '../domain/lab_measurement.dart';
import '../domain/labs_repository.dart';
import 'labs_mapper.dart';

class SupabaseLabsRepository implements LabsRepository {
  SupabaseLabsRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<List<LabIndicator>> indicators() => guardSupabase(() async {
    final rows = await _client
        .from('lab_indicators')
        .select(labIndicatorColumns)
        .order('sort_order');
    return rows.map(labIndicatorFromRow).toList();
  });

  @override
  Future<List<LabReport>> reports() => guardSupabase(() async {
    final rows = await _client
        .from('lab_reports')
        .select(labReportColumns)
        .order('taken_at');
    return rows.map(labReportFromRow).toList();
  });

  @override
  Future<List<LabMeasurement>> measurements() => guardSupabase(() async {
    final rows = await _client
        .from('lab_measurements')
        .select(labMeasurementColumns)
        .order('taken_at');
    return rows.map(labMeasurementFromRow).toList();
  });

  @override
  Future<LabMeasurement> addMeasurement({
    required String indicatorId,
    required double value,
    required DateTime takenAt,
  }) => guardSupabase(() async {
    final row = await _client
        .from('lab_measurements')
        .insert(
          manualMeasurementToRow(
            indicatorId: indicatorId,
            value: value,
            takenAt: takenAt,
          ),
        )
        .select(labMeasurementColumns)
        .single();
    return labMeasurementFromRow(row);
  });
}
