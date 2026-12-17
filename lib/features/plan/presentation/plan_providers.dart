import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/clock_provider.dart';
import '../data/demo_plan_repository.dart';
import '../domain/plan_calculator.dart';
import '../domain/plan_item.dart';
import '../domain/plan_repository.dart';
import '../domain/plan_status.dart';

part 'plan_providers.g.dart';

// TODO(supabase): заменить демо-реализацию на SupabasePlanRepository.
@Riverpod(keepAlive: true)
PlanRepository planRepository(Ref ref) =>
    DemoPlanRepository(clock: ref.watch(clockProvider));

@riverpod
Future<PlanOverview> planOverview(Ref ref) async {
  final repo = ref.watch(planRepositoryProvider);
  final now = ref.watch(clockProvider)();
  final (rules, records) = await (repo.rules(), repo.records()).wait;
  return buildPlan(rules, records, today: now);
}

/// Выбранный фильтр на экране плана; `null` — «Все».
@riverpod
class PlanFilter extends _$PlanFilter {
  @override
  PlanStatus? build() => null;

  void select(PlanStatus? status) => state = status;
}
