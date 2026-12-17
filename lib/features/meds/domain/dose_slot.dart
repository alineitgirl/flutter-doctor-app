import 'package:freezed_annotation/freezed_annotation.dart';

import 'dose_time.dart';
import 'medication.dart';

part 'dose_slot.freezed.dart';

/// Одна доза в расписании конкретного дня.
@freezed
abstract class DoseSlot with _$DoseSlot {
  const factory DoseSlot({
    required Medication medication,
    required DateTime date,
    required DoseTime time,
    required bool taken,
  }) = _DoseSlot;
}
