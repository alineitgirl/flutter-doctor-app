import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/labs/data/labs_mapper.dart';
import 'package:health_app/features/labs/domain/lab_indicator.dart';
import 'package:health_app/features/labs/domain/lab_measurement.dart';

void main() {
  test('indicator with one-sided range', () {
    expect(
      labIndicatorFromRow({
        'id': 'cholesterol',
        'name': 'Холестерин',
        'unit': 'ммоль/л',
        'ref_low': null,
        'ref_high': 5.2,
      }),
      const LabIndicator(
        id: 'cholesterol',
        name: 'Холестерин',
        unit: 'ммоль/л',
        refHigh: 5.2,
      ),
    );
  });

  test('integer numeric becomes double', () {
    final indicator = labIndicatorFromRow({
      'id': 'ferritin',
      'name': 'Ферритин',
      'unit': 'мкг/л',
      'ref_low': 30,
      'ref_high': 150,
    });
    expect(indicator.refLow, 30.0);
  });

  test('measurement and report from rows', () {
    expect(
      labMeasurementFromRow({
        'id': 'm1',
        'indicator_id': 'ferritin',
        'value': 14,
        'taken_at': '2026-12-12',
        'report_id': 'r1',
      }),
      LabMeasurement(
        id: 'm1',
        indicatorId: 'ferritin',
        value: 14,
        takenAt: DateTime.utc(2026, 12, 12),
        reportId: 'r1',
      ),
    );
    expect(
      labReportFromRow({
        'id': 'r1',
        'title': 'Общий анализ крови',
        'taken_at': '2026-12-12',
      }),
      LabReport(
        id: 'r1',
        title: 'Общий анализ крови',
        takenAt: DateTime.utc(2026, 12, 12),
      ),
    );
  });

  test('manual measurement row', () {
    expect(
      manualMeasurementToRow(
        indicatorId: 'ferritin',
        value: 32.5,
        takenAt: DateTime.utc(2026, 12, 17),
      ),
      {'indicator_id': 'ferritin', 'value': 32.5, 'taken_at': '2026-12-17'},
    );
  });
}
