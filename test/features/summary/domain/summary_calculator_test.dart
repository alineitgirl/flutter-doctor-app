import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/core/utils/date_utils.dart';
import 'package:health_app/features/labs/domain/lab_indicator.dart';
import 'package:health_app/features/labs/domain/lab_measurement.dart';
import 'package:health_app/features/labs/domain/labs_calculator.dart';
import 'package:health_app/features/meds/domain/dose_time.dart';
import 'package:health_app/features/meds/domain/medication.dart';
import 'package:health_app/features/plan/domain/plan_item.dart';
import 'package:health_app/features/summary/domain/doctor_summary.dart';
import 'package:health_app/features/summary/domain/summary_calculator.dart';
import 'package:health_app/features/visits/domain/visit.dart';

void main() {
  final now = DateTime(2026, 12, 17, 12);
  final today = dateOnly(now);
  DateTime ago(int days) => today.subtract(Duration(days: days));

  const ferritin = LabIndicator(
    id: 'ferritin',
    name: 'Ферритин',
    unit: 'мкг/л',
    refLow: 30,
    refHigh: 150,
  );
  const hb = LabIndicator(
    id: 'hb',
    name: 'Гемоглобин',
    unit: 'г/л',
    refLow: 120,
    refHigh: 160,
  );

  LabMeasurement m(String indicator, double value, int daysAgo) =>
      LabMeasurement(
        id: '$indicator-$daysAgo',
        indicatorId: indicator,
        value: value,
        takenAt: ago(daysAgo),
      );

  Medication med(String id, {int daysAgo = 0, int? duration}) => Medication(
    id: id,
    name: id,
    dosage: '1',
    times: const [DoseTime(9, 0)],
    startDate: ago(daysAgo),
    durationDays: duration,
  );

  Visit visit(String id, int daysAgo) =>
      Visit(id: id, date: ago(daysAgo), specialty: 'Терапевт');

  DoctorSummary build(
    SummaryOptions options, {
    List<LabMeasurement> measurements = const [],
    List<Medication> meds = const [],
    List<Visit> visits = const [],
  }) => buildSummary(
    patientName: 'Анна',
    options: options,
    indicators: const [ferritin, hb],
    measurements: measurements,
    meds: meds,
    plan: const PlanOverview(items: []),
    visits: visits,
    now: now,
  );

  test('sections can be switched off', () {
    final s = build(
      const SummaryOptions(labs: false, meds: false, visits: false),
      measurements: [m('hb', 130, 1)],
      meds: [med('d3')],
      visits: [visit('v', 3)],
    );
    expect(s.labs, isEmpty);
    expect(s.meds, isEmpty);
    expect(s.visits, isEmpty);
    expect(s.patientName, 'Анна');
    expect(s.generatedAt, now);
  });

  test('out of range first, trend over 6 months', () {
    final s = build(
      const SummaryOptions(),
      measurements: [
        m('hb', 128, 10),
        m('hb', 128.5, 100),
        m('ferritin', 40, 150),
        m('ferritin', 14, 5),
        // Старше 6 месяцев: в тренде не участвует.
        m('ferritin', 5, 400),
      ],
    );
    expect(s.labs.map((r) => r.indicator.id), ['ferritin', 'hb']);
    expect(s.labs.first.flag, RangeFlag.low);
    expect(s.labs.first.latest.value, 14);
    expect(s.labs.first.trend, Trend.down);
    expect(s.labs.last.trend, Trend.stable);
  });

  test('trend', () {
    expect(labTrend([m('hb', 120, 9)]), isNull);
    expect(labTrend([m('hb', 120, 9), m('hb', 130, 1)]), Trend.up);
    expect(labTrend([m('hb', 130, 9), m('hb', 120, 1)]), Trend.down);
    expect(labTrend([m('hb', 0, 9), m('hb', 0, 1)]), Trend.stable);
  });

  test('only medications active today, with course progress', () {
    final s = build(
      const SummaryOptions(),
      meds: [
        med('course', daysAgo: 17, duration: 30),
        med('always', daysAgo: 60),
        med('finished', daysAgo: 40, duration: 14),
      ],
    );
    expect(s.meds.map((r) => r.medication.id), ['course', 'always']);
    expect(s.meds.first.progress?.elapsedDays, 17);
    expect(s.meds.last.progress, isNull);
  });

  test('visits only when switched on, newest first', () {
    final s = build(
      const SummaryOptions(visits: true),
      visits: [visit('old', 300), visit('new', 3)],
    );
    expect(s.visits.map((v) => v.id), ['new', 'old']);
  });
}
