import 'package:freezed_annotation/freezed_annotation.dart';

part 'checkup_record.freezed.dart';

/// Когда пользователь последний раз проходил осмотр по правилу [ruleId].
@freezed
abstract class CheckupRecord with _$CheckupRecord {
  const factory CheckupRecord({
    required String ruleId,

    /// Дата последнего визита (только дата, UTC); `null` — визитов не было.
    DateTime? lastDoneAt,
  }) = _CheckupRecord;
}
