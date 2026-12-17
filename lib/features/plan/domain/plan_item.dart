import 'package:freezed_annotation/freezed_annotation.dart';

import 'checkup_rule.dart';
import 'plan_status.dart';

part 'plan_item.freezed.dart';

/// Пункт плана, рассчитанный на конкретную дату.
@freezed
abstract class PlanItem with _$PlanItem {
  const factory PlanItem({
    required CheckupRule rule,
    required PlanStatus status,
    DateTime? lastDoneAt,
    DateTime? nextDue,

    /// Дней до [nextDue] (отрицательное — просрочено); `null` без визитов.
    int? daysUntilDue,

    /// Полных месяцев с последнего визита; `null` без визитов.
    int? monthsSinceLast,
  }) = _PlanItem;
}

/// План целиком и сводные показатели.
@freezed
abstract class PlanOverview with _$PlanOverview {
  const PlanOverview._();

  const factory PlanOverview({required List<PlanItem> items}) = _PlanOverview;

  int get total => items.length;

  int get okCount => items.where((i) => i.status == PlanStatus.ok).length;

  /// Индекс заботы: доля пунктов «в порядке», в процентах (0 для пустого плана).
  int get careIndex => total == 0 ? 0 : (okCount * 100 / total).round();

  List<PlanItem> byStatus(PlanStatus status) =>
      items.where((i) => i.status == status).toList();
}
