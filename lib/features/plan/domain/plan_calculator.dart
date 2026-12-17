import 'checkup_record.dart';
import 'checkup_rule.dart';
import '../../../core/utils/date_utils.dart';
import 'plan_item.dart';
import 'plan_status.dart';

/// Сколько дней до срока считается «скоро».
const soonWindowDays = 30;

/// Строит план на дату [today]: статус каждого правила и сортировку.
///
/// Без визитов пункт просрочен. Внутри статуса — по сроку, пункты без
/// визитов первыми.
PlanOverview buildPlan(
  List<CheckupRule> rules,
  List<CheckupRecord> records, {
  required DateTime today,
}) {
  final day = dateOnly(today);
  final lastByRule = {
    for (final r in records)
      if (r.lastDoneAt != null) r.ruleId: dateOnly(r.lastDoneAt!),
  };

  final items = [
    for (final rule in rules) _itemFor(rule, lastByRule[rule.id], day),
  ]..sort(_compare);

  return PlanOverview(items: items);
}

PlanItem _itemFor(CheckupRule rule, DateTime? last, DateTime today) {
  if (last == null) {
    return PlanItem(rule: rule, status: PlanStatus.overdue);
  }
  final nextDue = addMonths(last, rule.intervalMonths);
  final days = nextDue.difference(today).inDays;
  final status = switch (days) {
    < 0 => PlanStatus.overdue,
    <= soonWindowDays => PlanStatus.soon,
    _ => PlanStatus.ok,
  };
  return PlanItem(
    rule: rule,
    status: status,
    lastDoneAt: last,
    nextDue: nextDue,
    daysUntilDue: days,
    monthsSinceLast: fullMonthsBetween(last, today),
  );
}

int _compare(PlanItem a, PlanItem b) {
  final byStatus = a.status.index.compareTo(b.status.index);
  if (byStatus != 0) return byStatus;
  final ad = a.nextDue, bd = b.nextDue;
  if (ad == null || bd == null) {
    if (ad == bd) return a.rule.title.compareTo(b.rule.title);
    return ad == null ? -1 : 1;
  }
  final byDue = ad.compareTo(bd);
  return byDue != 0 ? byDue : a.rule.title.compareTo(b.rule.title);
}
