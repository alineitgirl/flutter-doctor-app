import 'package:freezed_annotation/freezed_annotation.dart';

part 'lab_indicator.freezed.dart';

/// Показатель анализа (гемоглобин, ферритин…) с референсным диапазоном.
@freezed
abstract class LabIndicator with _$LabIndicator {
  const factory LabIndicator({
    required String id,
    required String name,
    required String unit,

    /// Нижняя граница нормы; `null` — не ограничена.
    double? refLow,

    /// Верхняя граница нормы; `null` — не ограничена.
    double? refHigh,
  }) = _LabIndicator;
}
