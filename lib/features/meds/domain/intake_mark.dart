import 'package:freezed_annotation/freezed_annotation.dart';

import 'dose_time.dart';

part 'intake_mark.freezed.dart';

/// Отметка «доза принята»: лекарство, день и время по расписанию.
@freezed
abstract class IntakeMark with _$IntakeMark {
  const factory IntakeMark({
    required String medicationId,

    /// День приёма (только дата, UTC).
    required DateTime date,
    required DoseTime time,
  }) = _IntakeMark;
}
