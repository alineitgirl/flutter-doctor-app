import 'package:freezed_annotation/freezed_annotation.dart';

part 'dose_time.freezed.dart';

/// Время приёма в течение дня (без даты и часового пояса).
@freezed
abstract class DoseTime with _$DoseTime implements Comparable<DoseTime> {
  const DoseTime._();

  @Assert('hour >= 0 && hour < 24')
  @Assert('minute >= 0 && minute < 60')
  const factory DoseTime(int hour, int minute) = _DoseTime;

  int get minutesOfDay => hour * 60 + minute;

  /// «09:00».
  String get label =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  @override
  int compareTo(DoseTime other) => minutesOfDay.compareTo(other.minutesOfDay);
}
