import '../../../core/utils/date_utils.dart';
import 'dose_slot.dart';
import 'dose_time.dart';
import 'intake_mark.dart';
import 'medication.dart';

/// Принимается ли лекарство в день [day]: с даты начала и, для курса,
/// [Medication.durationDays] дней подряд.
bool isActiveOn(Medication med, DateTime day) {
  final offset = daysBetween(med.startDate, day);
  if (offset < 0) return false;
  final duration = med.durationDays;
  return duration == null || offset < duration;
}

/// Расписание на день: дозы активных лекарств по времени, затем по названию.
List<DoseSlot> dosesForDay(
  List<Medication> meds,
  List<IntakeMark> marks,
  DateTime day,
) {
  final date = dateOnly(day);
  final taken = {
    for (final m in marks)
      if (dateOnly(m.date) == date) (m.medicationId, m.time),
  };

  return [
    for (final med in meds)
      if (isActiveOn(med, date))
        for (final time in med.times)
          DoseSlot(
            medication: med,
            date: date,
            time: time,
            taken: taken.contains((med.id, time)),
          ),
  ]..sort((a, b) {
    final byTime = a.time.compareTo(b.time);
    return byTime != 0
        ? byTime
        : a.medication.name.compareTo(b.medication.name);
  });
}

/// Прогресс курса на дату [today].
typedef CourseProgress = ({
  int elapsedDays,
  int remainingDays,
  double fraction,
});

/// Прогресс курса; для постоянного приёма — `null`.
CourseProgress? courseProgress(Medication med, DateTime today) {
  final duration = med.durationDays;
  if (duration == null || duration <= 0) return null;
  final elapsed = daysBetween(med.startDate, today).clamp(0, duration);
  return (
    elapsedDays: elapsed,
    remainingDays: duration - elapsed,
    fraction: elapsed / duration,
  );
}

/// Ближайшая непринятая доза: сегодня не раньше [now], иначе первая завтра.
DoseSlot? nextDose(
  List<Medication> meds,
  List<IntakeMark> marks,
  DateTime now,
) {
  final nowTime = DoseTime(now.hour, now.minute);
  final today = dosesForDay(meds, marks, now);
  for (final slot in today) {
    if (!slot.taken && slot.time.compareTo(nowTime) >= 0) return slot;
  }
  final tomorrow = dosesForDay(
    meds,
    marks,
    dateOnly(now).add(const Duration(days: 1)),
  );
  for (final slot in tomorrow) {
    if (!slot.taken) return slot;
  }
  return null;
}
