import '../../../core/utils/date_utils.dart';
import '../../labs/domain/lab_indicator.dart';
import '../../labs/domain/lab_measurement.dart';
import '../../labs/domain/labs_calculator.dart';
import '../../meds/domain/medication.dart';
import '../../meds/domain/meds_calculator.dart';
import '../../plan/domain/plan_item.dart';
import '../../visits/domain/visit.dart';
import '../../visits/domain/visits_calculator.dart';
import 'doctor_summary.dart';

/// Период, за который показывается направление изменения показателя.
const summaryTrendPeriod = LabPeriod.months6;

/// Собирает сводку на момент [now] с учётом выбранных разделов.
DoctorSummary buildSummary({
  required String? patientName,
  required SummaryOptions options,
  required List<LabIndicator> indicators,
  required List<LabMeasurement> measurements,
  required List<Medication> meds,
  required PlanOverview plan,
  required List<Visit> visits,
  required DateTime now,
}) {
  final today = dateOnly(now);
  return DoctorSummary(
    patientName: patientName,
    generatedAt: now,
    labs: options.labs
        ? [
            for (final s in indicatorSummaries(indicators, measurements))
              (
                indicator: s.indicator,
                latest: s.latest,
                flag: s.flag,
                trend: labTrend(
                  inPeriod(
                    seriesFor(s.indicator.id, measurements),
                    summaryTrendPeriod,
                    today,
                  ),
                ),
              ),
          ]
        : const [],
    meds: options.meds
        ? [
            for (final m in meds)
              if (isActiveOn(m, today))
                (medication: m, progress: courseProgress(m, today)),
          ]
        : const [],
    plan: plan,
    visits: options.visits ? sortedByDateDesc(visits) : const [],
  );
}

/// Сравнивает первое и последнее значение ряда (по возрастанию даты).
/// Изменение меньше 1% считается отсутствием изменения.
Trend? labTrend(List<LabMeasurement> series) {
  if (series.length < 2) return null;
  final first = series.first.value, last = series.last.value;
  final base = first.abs() < 1e-9 ? 1.0 : first.abs();
  final change = (last - first) / base;
  if (change.abs() < 0.01) return Trend.stable;
  return change > 0 ? Trend.up : Trend.down;
}
