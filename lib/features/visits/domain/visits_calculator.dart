import '../../../core/utils/date_utils.dart';
import '../../plan/domain/checkup_record.dart';
import 'visit.dart';

/// Лента: новые сверху; при равной дате — по id для стабильного порядка.
List<Visit> sortedByDateDesc(Iterable<Visit> visits) =>
    [...visits]..sort((a, b) {
      final byDate = b.date.compareTo(a.date);
      return byDate != 0 ? byDate : a.id.compareTo(b.id);
    });

/// Дата последнего визита по каждому правилу плана.
/// Визиты без правила на план не влияют.
List<CheckupRecord> lastVisitsByRule(Iterable<Visit> visits) {
  final last = <String, DateTime>{};
  for (final v in visits) {
    final ruleId = v.ruleId;
    if (ruleId == null) continue;
    final date = dateOnly(v.date);
    final current = last[ruleId];
    if (current == null || date.isAfter(current)) last[ruleId] = date;
  }
  return [
    for (final e in last.entries)
      CheckupRecord(ruleId: e.key, lastDoneAt: e.value),
  ];
}

typedef VisitStats = ({int lastYear, int withDocuments});

/// Сводка для шапки журнала: визиты за последние 365 дней и с документами.
VisitStats visitStats(Iterable<Visit> visits, DateTime today) {
  var lastYear = 0, withDocuments = 0;
  for (final v in visits) {
    final age = daysBetween(v.date, today);
    if (age >= 0 && age < 365) lastYear++;
    if (v.attachments.isNotEmpty) withDocuments++;
  }
  return (lastYear: lastYear, withDocuments: withDocuments);
}
