import 'lab_indicator.dart';
import 'lab_measurement.dart';

abstract interface class LabsRepository {
  /// Справочник показателей.
  Future<List<LabIndicator>> indicators();

  Future<List<LabReport>> reports();

  Future<List<LabMeasurement>> measurements();

  /// Значение, введённое вручную (без бланка).
  Future<LabMeasurement> addMeasurement({
    required String indicatorId,
    required double value,
    required DateTime takenAt,
  });
}
