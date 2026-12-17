import 'package:freezed_annotation/freezed_annotation.dart';

part 'checkup_rule.freezed.dart';

/// Правило периодичности из справочника: какой осмотр и как часто.
@freezed
abstract class CheckupRule with _$CheckupRule {
  const factory CheckupRule({
    required String id,
    required String title,

    /// Ключ иконки; сопоставляется с конкретной иконкой в presentation.
    required String iconKey,
    required int intervalMonths,
  }) = _CheckupRule;
}
