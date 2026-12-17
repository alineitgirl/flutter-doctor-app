import '../../../core/utils/date_utils.dart';
import 'lab_indicator.dart';
import 'lab_measurement.dart';

/// Положение значения относительно референсного диапазона.
enum RangeFlag { low, normal, high }

/// Сравнивает значение с нормой. Границы входят в норму.
RangeFlag rangeFlag(double value, LabIndicator indicator) {
  final low = indicator.refLow, high = indicator.refHigh;
  if (low != null && value < low) return RangeFlag.low;
  if (high != null && value > high) return RangeFlag.high;
  return RangeFlag.normal;
}

/// Период графика динамики.
enum LabPeriod {
  months3(3),
  months6(6),
  year(12),
  all(null);

  const LabPeriod(this.months);

  /// Длина периода в месяцах; `null` — вся история.
  final int? months;
}

/// Значения показателя по возрастанию даты (при равной — по id).
List<LabMeasurement> seriesFor(
  String indicatorId,
  Iterable<LabMeasurement> measurements,
) =>
    [
      for (final m in measurements)
        if (m.indicatorId == indicatorId) m,
    ]..sort((a, b) {
      final byDate = a.takenAt.compareTo(b.takenAt);
      return byDate != 0 ? byDate : a.id.compareTo(b.id);
    });

/// Оставляет значения за последние [period] от [today] включительно.
List<LabMeasurement> inPeriod(
  List<LabMeasurement> series,
  LabPeriod period,
  DateTime today,
) {
  final months = period.months;
  if (months == null) return series;
  final from = addMonths(dateOnly(today), -months);
  return [
    for (final m in series)
      if (!dateOnly(m.takenAt).isBefore(from)) m,
  ];
}

/// Сводка по показателю для плитки на экране анализов.
typedef IndicatorSummary = ({
  LabIndicator indicator,
  LabMeasurement latest,
  RangeFlag flag,

  /// Последние значения для мини-графика, по возрастанию даты.
  List<double> trend,
});

/// Сводки по показателям, у которых есть хотя бы одно значение.
/// Сначала вне нормы, затем в порядке справочника.
List<IndicatorSummary> indicatorSummaries(
  List<LabIndicator> indicators,
  Iterable<LabMeasurement> measurements, {
  int trendLength = 5,
}) {
  final result = <IndicatorSummary>[];
  for (final indicator in indicators) {
    final series = seriesFor(indicator.id, measurements);
    if (series.isEmpty) continue;
    final latest = series.last;
    final tail = series.length > trendLength
        ? series.sublist(series.length - trendLength)
        : series;
    result.add((
      indicator: indicator,
      latest: latest,
      flag: rangeFlag(latest.value, indicator),
      trend: [for (final m in tail) m.value],
    ));
  }
  // Стабильная сортировка: отклонения наверх, порядок справочника внутри.
  final outOfRange = [
    for (final s in result)
      if (s.flag != RangeFlag.normal) s,
  ];
  return [
    ...outOfRange,
    for (final s in result)
      if (s.flag == RangeFlag.normal) s,
  ];
}

/// Сводка по бланку: сколько значений и сколько вне нормы.
typedef ReportSummary = ({LabReport report, int total, int outOfRange});

/// Самый свежий бланк со счётчиками; `null`, если бланков нет.
ReportSummary? latestReport(
  List<LabReport> reports,
  List<LabIndicator> indicators,
  Iterable<LabMeasurement> measurements,
) {
  if (reports.isEmpty) return null;
  final report = reports.reduce((a, b) => b.takenAt.isAfter(a.takenAt) ? b : a);
  final byId = {for (final i in indicators) i.id: i};
  var total = 0, outOfRange = 0;
  for (final m in measurements) {
    if (m.reportId != report.id) continue;
    total++;
    final indicator = byId[m.indicatorId];
    if (indicator != null &&
        rangeFlag(m.value, indicator) != RangeFlag.normal) {
      outOfRange++;
    }
  }
  return (report: report, total: total, outOfRange: outOfRange);
}

/// Шкала оси Y графика: от 0 до [max] с шагом [step] (4 деления).
typedef ChartScale = ({double max, double step});

/// Подбирает «круглую» шкалу, чтобы поместились значения и нижняя граница
/// нормы. Верхняя граница учитывается, только если она не сильно выше
/// значений, иначе график сплющится (ферритин 14 при норме до 150).
ChartScale chartScale(List<double> values, LabIndicator indicator) {
  var top = values.isEmpty ? 0.0 : values.reduce((a, b) => a > b ? a : b);
  final low = indicator.refLow, high = indicator.refHigh;
  if (low != null && low > top) top = low;
  if (high != null && high > top && high <= top * 1.5) top = high;
  if (top <= 0) return (max: 4, step: 1);
  final step = _niceNumber(top * 1.15 / 4);
  return (max: step * 4, step: step);
}

/// Ближайшее сверху «круглое» число вида 1, 2, 2.5, 5 × 10ⁿ.
double _niceNumber(double x) {
  var pow10 = 1.0;
  while (x >= pow10 * 10) {
    pow10 *= 10;
  }
  while (x < pow10) {
    pow10 /= 10;
  }
  final f = x / pow10;
  final nice = f <= 1
      ? 1.0
      : f <= 2
      ? 2.0
      : f <= 2.5
      ? 2.5
      : f <= 5
      ? 5.0
      : 10.0;
  return nice * pow10;
}
