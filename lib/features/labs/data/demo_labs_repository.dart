import '../../../core/utils/date_utils.dart';
import '../domain/lab_indicator.dart';
import '../domain/lab_measurement.dart';
import '../domain/labs_repository.dart';

/// Демо-данные анализов до подключения Supabase; изменения живут в памяти.
///
/// Шесть ежемесячных бланков; в последнем 8 показателей, ферритин ниже
/// нормы и снижается, как на макете.
class DemoLabsRepository implements LabsRepository {
  DemoLabsRepository({required this.clock}) {
    final today = dateOnly(clock());
    // Бланки сданы за 5 дней до «месячной даты»: 12 декабря, 12 ноября…
    DateTime reportDate(int monthsAgo) =>
        addMonths(today, -monthsAgo).subtract(const Duration(days: 5));

    // Значения от старых к новым (5 месяцев назад → последний бланк).
    const series = {
      'hemoglobin': [118.0, 122, 124, 121, 126, 128],
      'ferritin': [38.0, 31, 26, 22, 17, 14],
      'glucose': [5.3, 4.9, 5.1, 4.6, 4.8, 5.1],
      'cholesterol': [5.6, 5.4, 5.0, 5.0, 4.9, 4.8],
    };
    const latestOnly = {
      'leukocytes': 6.2,
      'erythrocytes': 4.5,
      'platelets': 245.0,
      'esr': 8.0,
    };

    for (var monthsAgo = 5; monthsAgo >= 0; monthsAgo--) {
      final report = LabReport(
        id: 'demo-report-$monthsAgo',
        title: 'Общий анализ крови',
        takenAt: reportDate(monthsAgo),
      );
      _reports.add(report);
      final index = 5 - monthsAgo;
      void add(String indicatorId, double value) => _measurements.add(
        LabMeasurement(
          id: 'demo-$indicatorId-$index',
          indicatorId: indicatorId,
          value: value,
          takenAt: report.takenAt,
          reportId: report.id,
        ),
      );
      series.forEach((id, values) => add(id, values[index].toDouble()));
      if (monthsAgo == 0) latestOnly.forEach(add);
    }
  }

  final DateTime Function() clock;
  final List<LabReport> _reports = [];
  final List<LabMeasurement> _measurements = [];
  int _nextId = 1;

  static const _indicators = [
    LabIndicator(
      id: 'hemoglobin',
      name: 'Гемоглобин',
      unit: 'г/л',
      refLow: 120,
      refHigh: 160,
    ),
    LabIndicator(
      id: 'ferritin',
      name: 'Ферритин',
      unit: 'мкг/л',
      refLow: 30,
      refHigh: 150,
    ),
    LabIndicator(
      id: 'glucose',
      name: 'Глюкоза',
      unit: 'ммоль/л',
      refLow: 3.9,
      refHigh: 5.5,
    ),
    LabIndicator(
      id: 'cholesterol',
      name: 'Холестерин',
      unit: 'ммоль/л',
      refHigh: 5.2,
    ),
    LabIndicator(
      id: 'leukocytes',
      name: 'Лейкоциты',
      unit: '×10⁹/л',
      refLow: 4,
      refHigh: 9,
    ),
    LabIndicator(
      id: 'erythrocytes',
      name: 'Эритроциты',
      unit: '×10¹²/л',
      refLow: 3.8,
      refHigh: 5.1,
    ),
    LabIndicator(
      id: 'platelets',
      name: 'Тромбоциты',
      unit: '×10⁹/л',
      refLow: 150,
      refHigh: 400,
    ),
    LabIndicator(id: 'esr', name: 'СОЭ', unit: 'мм/ч', refLow: 2, refHigh: 15),
  ];

  @override
  Future<List<LabIndicator>> indicators() async => _indicators;

  @override
  Future<List<LabReport>> reports() async => List.unmodifiable(_reports);

  @override
  Future<List<LabMeasurement>> measurements() async =>
      List.unmodifiable(_measurements);

  @override
  Future<LabMeasurement> addMeasurement({
    required String indicatorId,
    required double value,
    required DateTime takenAt,
  }) async {
    final m = LabMeasurement(
      id: 'manual-${_nextId++}',
      indicatorId: indicatorId,
      value: value,
      takenAt: dateOnly(takenAt),
    );
    _measurements.add(m);
    return m;
  }
}
