import '../../labs/domain/lab_indicator.dart';
import '../../labs/domain/lab_measurement.dart';
import '../../labs/domain/labs_calculator.dart';
import '../../meds/domain/medication.dart';
import '../../meds/domain/meds_calculator.dart';
import '../../plan/domain/plan_item.dart';
import '../../visits/domain/visit.dart';

/// Какие разделы включить в сводку (переключатели на экране 12).
class SummaryOptions {
  const SummaryOptions({
    this.labs = true,
    this.meds = true,
    this.visits = false,
  });

  final bool labs;
  final bool meds;
  final bool visits;

  SummaryOptions copyWith({bool? labs, bool? meds, bool? visits}) =>
      SummaryOptions(
        labs: labs ?? this.labs,
        meds: meds ?? this.meds,
        visits: visits ?? this.visits,
      );

  @override
  bool operator ==(Object other) =>
      other is SummaryOptions &&
      other.labs == labs &&
      other.meds == meds &&
      other.visits == visits;

  @override
  int get hashCode => Object.hash(labs, meds, visits);
}

/// Направление изменения показателя за период.
enum Trend { up, down, stable }

/// Строка раздела анализов: последнее значение и отметка относительно
/// референса. Без выводов — только факты.
typedef SummaryLabRow = ({
  LabIndicator indicator,
  LabMeasurement latest,
  RangeFlag flag,

  /// Изменение за [summaryTrendPeriod]; `null`, если значение одно.
  Trend? trend,
});

typedef SummaryMedRow = ({Medication medication, CourseProgress? progress});

/// Данные сводки для врача; пустой список — раздел выключен или пуст.
class DoctorSummary {
  const DoctorSummary({
    required this.patientName,
    required this.generatedAt,
    required this.labs,
    required this.meds,
    required this.plan,
    required this.visits,
  });

  final String? patientName;
  final DateTime generatedAt;
  final List<SummaryLabRow> labs;
  final List<SummaryMedRow> meds;
  final PlanOverview plan;
  final List<Visit> visits;
}
