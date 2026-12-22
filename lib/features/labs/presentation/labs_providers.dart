import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/config/env.dart';
import '../../../core/supabase/supabase_providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../../core/providers/clock_provider.dart';
import '../data/demo_labs_repository.dart';
import '../data/supabase_labs_repository.dart';
import '../domain/lab_indicator.dart';
import '../domain/lab_measurement.dart';
import '../domain/labs_calculator.dart';
import '../domain/labs_repository.dart';

part 'labs_providers.freezed.dart';
part 'labs_providers.g.dart';

/// Пересоздаётся при смене пользователя, вместе с ним — данные в памяти.
@Riverpod(keepAlive: true)
LabsRepository labsRepository(Ref ref) {
  ref.watch(currentUserIdProvider);
  return Env.hasSupabase
      ? SupabaseLabsRepository(ref.watch(supabaseClientProvider))
      : DemoLabsRepository(clock: ref.watch(clockProvider));
}

/// Все данные анализов одним снимком.
@freezed
abstract class LabsState with _$LabsState {
  const factory LabsState({
    required List<LabIndicator> indicators,
    required List<LabReport> reports,
    required List<LabMeasurement> measurements,
  }) = _LabsState;
}

@Riverpod(keepAlive: true)
class LabsController extends _$LabsController {
  @override
  Future<LabsState> build() async {
    final repo = ref.watch(labsRepositoryProvider);
    final (indicators, reports, measurements) = await (
      repo.indicators(),
      repo.reports(),
      repo.measurements(),
    ).wait;
    return LabsState(
      indicators: indicators,
      reports: reports,
      measurements: measurements,
    );
  }

  Future<void> addMeasurement({
    required String indicatorId,
    required double value,
    required DateTime takenAt,
  }) async {
    final m = await ref
        .read(labsRepositoryProvider)
        .addMeasurement(
          indicatorId: indicatorId,
          value: value,
          takenAt: takenAt,
        );
    final current = await future;
    state = AsyncData(
      current.copyWith(measurements: [...current.measurements, m]),
    );
  }
}

/// Экран 06: плитки показателей и последний бланк.
typedef LabsOverview = ({
  List<IndicatorSummary> indicators,
  ReportSummary? latestReport,
});

@riverpod
Future<LabsOverview> labsOverview(Ref ref) async {
  final s = await ref.watch(labsControllerProvider.future);
  return (
    indicators: indicatorSummaries(s.indicators, s.measurements),
    latestReport: latestReport(s.reports, s.indicators, s.measurements),
  );
}

/// Выбранный период графика на экране динамики.
@riverpod
class SelectedLabPeriod extends _$SelectedLabPeriod {
  @override
  LabPeriod build() => LabPeriod.months6;

  void select(LabPeriod period) => state = period;
}

/// Экран 07: показатель и вся его история (по возрастанию даты).
typedef IndicatorDetails = ({
  LabIndicator indicator,
  List<LabMeasurement> series,
});

/// `null`, если показателя нет в справочнике.
@riverpod
Future<IndicatorDetails?> indicatorDetails(Ref ref, String id) async {
  final s = await ref.watch(labsControllerProvider.future);
  for (final indicator in s.indicators) {
    if (indicator.id == id) {
      return (indicator: indicator, series: seriesFor(id, s.measurements));
    }
  }
  return null;
}
