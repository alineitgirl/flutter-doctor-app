import '../../../core/utils/date_utils.dart';
import '../../meds/domain/dose_time.dart';
import '../../meds/domain/intake_mark.dart';
import '../../meds/domain/medication.dart';
import '../../meds/domain/meds_calculator.dart';
import '../../plan/domain/plan_calculator.dart';
import '../../plan/domain/plan_item.dart';
import '../../visits/domain/visit.dart';
import '../../visits/domain/visits_calculator.dart';
import 'reminder.dart';

/// На сколько дней вперёд планируются уведомления. Окно продлевается при
/// каждом запуске приложения; так не упираемся в лимит будильников Android.
const reminderHorizonDays = 14;

/// Время напоминаний об осмотрах.
const checkupReminderTime = DoseTime(10, 0);

/// Как часто напоминать о просроченном осмотре.
const overdueRepeatDays = 7;

/// Все напоминания в окне `[now, now + horizonDays)`.
///
/// - Дозы: каждая непринятая доза активных лекарств в своё время.
/// - Осмотры: за [soonWindowDays] до срока, в день срока и раз в
///   [overdueRepeatDays] после него, в [checkupReminderTime]. Пропускаются
///   правила, у последнего визита которых выключено «Напомнить».
List<Reminder> buildReminders({
  required List<Medication> meds,
  required List<IntakeMark> marks,
  required List<PlanItem> planItems,
  required List<Visit> visits,
  required DateTime now,
  int horizonDays = reminderHorizonDays,
}) {
  final today = dateOnly(now);
  final end = today.add(Duration(days: horizonDays));
  final result = <Reminder>[];

  DateTime localAt(DateTime day, DoseTime time) =>
      DateTime(day.year, day.month, day.day, time.hour, time.minute);

  for (var day = today; day.isBefore(end); day = day.add(_day)) {
    for (final slot in dosesForDay(meds, marks, day)) {
      if (slot.taken) continue;
      final at = localAt(day, slot.time);
      if (!at.isAfter(now)) continue;
      result.add(
        Reminder(
          id: reminderId('dose', slot.medication.id, at),
          at: at,
          subject: DoseReminder(
            medicationId: slot.medication.id,
            medicationName: slot.medication.name,
            dosage: slot.medication.dosage,
            time: slot.time,
          ),
        ),
      );
    }
  }

  final muted = _mutedRules(visits);
  for (final item in planItems) {
    final due = item.nextDue;
    if (due == null || muted.contains(item.rule.id)) continue;

    for (final (date, stage) in _checkupDates(dateOnly(due), today, end)) {
      final at = localAt(date, checkupReminderTime);
      if (!at.isAfter(now)) continue;
      result.add(
        Reminder(
          id: reminderId('checkup', item.rule.id, at),
          at: at,
          subject: CheckupReminder(
            ruleId: item.rule.id,
            ruleTitle: item.rule.title,
            stage: stage,
          ),
        ),
      );
    }
  }

  return result..sort((a, b) => a.at.compareTo(b.at));
}

const _day = Duration(days: 1);

/// Даты напоминаний об осмотре со сроком [due] внутри `[from, end)`.
Iterable<(DateTime, CheckupStage)> _checkupDates(
  DateTime due,
  DateTime from,
  DateTime end,
) sync* {
  bool inWindow(DateTime d) => !d.isBefore(from) && d.isBefore(end);

  final soon = due.subtract(const Duration(days: soonWindowDays));
  if (inWindow(soon)) yield (soon, CheckupStage.soon);
  if (inWindow(due)) yield (due, CheckupStage.due);

  // Первое еженедельное напоминание не раньше [from].
  final passed = daysBetween(due, from);
  var k = passed <= 0
      ? 1
      : (passed + overdueRepeatDays - 1) ~/ overdueRepeatDays;
  if (k < 1) k = 1;
  for (
    var d = due.add(Duration(days: k * overdueRepeatDays));
    d.isBefore(end);
    d = d.add(const Duration(days: overdueRepeatDays))
  ) {
    yield (d, CheckupStage.overdue);
  }
}

/// Правила, у последнего визита которых напоминание выключено.
Set<String> _mutedRules(List<Visit> visits) {
  final latest = <String, Visit>{};
  for (final v in sortedByDateDesc(visits)) {
    final ruleId = v.ruleId;
    if (ruleId != null) latest.putIfAbsent(ruleId, () => v);
  }
  return {
    for (final e in latest.entries)
      if (!e.value.remindNext) e.key,
  };
}

/// Детерминированный id уведомления (FNV-1a, 31 бит): `String.hashCode`
/// между запусками не стабилен.
int reminderId(String kind, String entityId, DateTime at) {
  final key =
      '$kind|$entityId|${at.year}-${at.month}-${at.day}T${at.hour}:${at.minute}';
  var hash = 0x811c9dc5;
  for (final unit in key.codeUnits) {
    hash ^= unit;
    hash = (hash * 0x01000193) & 0xffffffff;
  }
  return hash & 0x7fffffff;
}
