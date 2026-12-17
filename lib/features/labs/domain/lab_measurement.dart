import 'package:freezed_annotation/freezed_annotation.dart';

part 'lab_measurement.freezed.dart';

/// Одно значение показателя на дату.
@freezed
abstract class LabMeasurement with _$LabMeasurement {
  const factory LabMeasurement({
    required String id,
    required String indicatorId,
    required double value,

    /// Дата сдачи анализа (только дата, UTC).
    required DateTime takenAt,

    /// Бланк, из которого значение; `null` — введено вручную.
    String? reportId,
  }) = _LabMeasurement;
}

/// Бланк анализов: набор значений, сданных в один день.
@freezed
abstract class LabReport with _$LabReport {
  const factory LabReport({
    required String id,
    required String title,
    required DateTime takenAt,
  }) = _LabReport;
}
