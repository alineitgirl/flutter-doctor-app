import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/labs/domain/lab_indicator.dart';
import 'package:health_app/features/labs/domain/lab_measurement.dart';
import 'package:health_app/features/labs/domain/labs_calculator.dart';

const _ferritin = LabIndicator(
  id: 'ferritin',
  name: 'Ферритин',
  unit: 'мкг/л',
  refLow: 30,
  refHigh: 150,
);
const _cholesterol = LabIndicator(
  id: 'cholesterol',
  name: 'Холестерин',
  unit: 'ммоль/л',
  refHigh: 5.2,
);
const _noRange = LabIndicator(id: 'x', name: 'X', unit: 'u');

LabMeasurement _m(
  String id,
  String indicatorId,
  double value,
  DateTime date, {
  String? reportId,
}) => LabMeasurement(
  id: id,
  indicatorId: indicatorId,
  value: value,
  takenAt: date,
  reportId: reportId,
);

void main() {
  final today = DateTime.utc(2026, 12, 17);

  group('rangeFlag', () {
    test('bounds are inside the norm', () {
      expect(rangeFlag(30, _ferritin), RangeFlag.normal);
      expect(rangeFlag(150, _ferritin), RangeFlag.normal);
      expect(rangeFlag(29.9, _ferritin), RangeFlag.low);
      expect(rangeFlag(150.1, _ferritin), RangeFlag.high);
    });

    test('open-ended ranges check only the defined side', () {
      expect(rangeFlag(0.1, _cholesterol), RangeFlag.normal);
      expect(rangeFlag(5.3, _cholesterol), RangeFlag.high);
      expect(rangeFlag(1e6, _noRange), RangeFlag.normal);
    });
  });

  test('seriesFor filters by indicator and sorts by date', () {
    final series = seriesFor('ferritin', [
      _m('b', 'ferritin', 20, DateTime.utc(2026, 9, 1)),
      _m('c', 'glucose', 5, DateTime.utc(2026, 8, 1)),
      _m('a', 'ferritin', 30, DateTime.utc(2026, 6, 1)),
    ]);
    expect(series.map((m) => m.id), ['a', 'b']);
  });

  group('inPeriod', () {
    final series = [
      _m('old', 'f', 1, DateTime.utc(2025, 1, 1)),
      _m('edge', 'f', 2, DateTime.utc(2026, 9, 17)),
      _m('before', 'f', 3, DateTime.utc(2026, 9, 16)),
      _m('new', 'f', 4, DateTime.utc(2026, 12, 1)),
    ];

    test('3 months includes the boundary day', () {
      final ids = inPeriod(series, LabPeriod.months3, today).map((m) => m.id);
      expect(ids, ['edge', 'new']);
    });

    test('all keeps everything', () {
      expect(inPeriod(series, LabPeriod.all, today), series);
    });
  });

  test('indicatorSummaries: out of range first, trend of last values', () {
    final summaries = indicatorSummaries(
      [_cholesterol, _ferritin, _noRange],
      [
        for (var i = 0; i < 7; i++)
          _m('f$i', 'ferritin', 40.0 - i * 4, DateTime.utc(2026, 1 + i, 1)),
        _m('c', 'cholesterol', 4.8, DateTime.utc(2026, 6, 1)),
      ],
    );

    expect(summaries.map((s) => s.indicator.id), ['ferritin', 'cholesterol']);
    final ferritin = summaries.first;
    expect(ferritin.latest.value, 16);
    expect(ferritin.flag, RangeFlag.low);
    expect(ferritin.trend, [32, 28, 24, 20, 16]);
  });

  group('latestReport', () {
    test('counts values and deviations of the newest report', () {
      final summary = latestReport(
        [
          LabReport(
            id: 'r1',
            title: 'Старый',
            takenAt: DateTime.utc(2026, 1, 1),
          ),
          LabReport(
            id: 'r2',
            title: 'Новый',
            takenAt: DateTime.utc(2026, 12, 1),
          ),
        ],
        [_ferritin, _cholesterol],
        [
          _m('1', 'ferritin', 14, DateTime.utc(2026, 12, 1), reportId: 'r2'),
          _m(
            '2',
            'cholesterol',
            4.8,
            DateTime.utc(2026, 12, 1),
            reportId: 'r2',
          ),
          _m('3', 'ferritin', 10, DateTime.utc(2026, 1, 1), reportId: 'r1'),
          _m('4', 'ferritin', 5, DateTime.utc(2026, 12, 5)),
        ],
      )!;

      expect(summary.report.id, 'r2');
      expect(summary.total, 2);
      expect(summary.outOfRange, 1);
    });

    test('no reports gives null', () {
      expect(latestReport(const [], const [], const []), isNull);
    });
  });

  group('chartScale', () {
    test('ignores a far upper bound so low values stay readable', () {
      // Ферритин 14–38 при норме 30–150: шкала не тянется до 150.
      final scale = chartScale([38, 31, 26, 22, 17, 14], _ferritin);
      expect(scale.max, lessThan(150));
      expect(scale.max, greaterThanOrEqualTo(38));
      expect(scale.max, scale.step * 4);
    });

    test('includes a close upper bound and the lower bound', () {
      expect(chartScale([5.1, 4.8], _cholesterol).max, greaterThan(5.2));
      // Все значения ниже нижней границы — полоса нормы всё равно видна.
      expect(chartScale([10, 12], _ferritin).max, greaterThan(30));
    });

    test('uses round steps', () {
      for (final step in [
        chartScale([128], _noRange).step,
        chartScale([5.3], _noRange).step,
        chartScale([0.7], _noRange).step,
      ]) {
        var f = step;
        while (f >= 10) {
          f /= 10;
        }
        while (f < 1) {
          f *= 10;
        }
        expect([1, 2, 2.5, 5, 10], contains(closeTo(f, 1e-9)));
      }
    });
  });
}
