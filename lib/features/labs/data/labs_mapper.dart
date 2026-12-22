import '../../../core/supabase/pg_types.dart';
import '../domain/lab_indicator.dart';
import '../domain/lab_measurement.dart';

const labIndicatorColumns = 'id, name, unit, ref_low, ref_high';
const labReportColumns = 'id, title, taken_at';
const labMeasurementColumns = 'id, indicator_id, value, taken_at, report_id';

LabIndicator labIndicatorFromRow(Map<String, dynamic> row) => LabIndicator(
  id: row['id'] as String,
  name: row['name'] as String,
  unit: row['unit'] as String,
  refLow: parsePgNumericOrNull(row['ref_low']),
  refHigh: parsePgNumericOrNull(row['ref_high']),
);

LabReport labReportFromRow(Map<String, dynamic> row) => LabReport(
  id: row['id'] as String,
  title: row['title'] as String,
  takenAt: parsePgDate(row['taken_at']),
);

LabMeasurement labMeasurementFromRow(Map<String, dynamic> row) =>
    LabMeasurement(
      id: row['id'] as String,
      indicatorId: row['indicator_id'] as String,
      value: parsePgNumeric(row['value']),
      takenAt: parsePgDate(row['taken_at']),
      reportId: row['report_id'] as String?,
    );

Map<String, dynamic> manualMeasurementToRow({
  required String indicatorId,
  required double value,
  required DateTime takenAt,
}) => {
  'indicator_id': indicatorId,
  'value': value,
  'taken_at': formatPgDate(takenAt),
};
