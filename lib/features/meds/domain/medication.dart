import 'package:freezed_annotation/freezed_annotation.dart';

import 'dose_time.dart';

part 'medication.freezed.dart';

/// Лекарство с расписанием приёма.
@freezed
abstract class Medication with _$Medication {
  const Medication._();

  const factory Medication({
    required String id,
    required String name,

    /// «1 капсула», «2 таблетки».
    required String dosage,

    /// «после еды»; необязательно.
    String? instruction,
    required List<DoseTime> times,

    /// Дата начала (только дата, UTC).
    required DateTime startDate,

    /// Длительность курса в днях; `null` — постоянный приём.
    int? durationDays,
  }) = _Medication;

  bool get isCourse => durationDays != null;
}

/// Данные нового лекарства до сохранения (без id).
@freezed
abstract class MedicationDraft with _$MedicationDraft {
  const factory MedicationDraft({
    required String name,
    required String dosage,
    String? instruction,
    required List<DoseTime> times,
    required DateTime startDate,
    int? durationDays,
  }) = _MedicationDraft;
}
