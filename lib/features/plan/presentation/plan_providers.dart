import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/config/env.dart';
import '../../../core/supabase/supabase_providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../../core/providers/clock_provider.dart';
import '../../visits/domain/visits_calculator.dart';
import '../../visits/presentation/visits_providers.dart';
import '../data/demo_plan_repository.dart';
import '../data/supabase_plan_repository.dart';
import '../domain/checkup_rule.dart';
import '../domain/plan_calculator.dart';
import '../domain/plan_item.dart';
import '../domain/plan_repository.dart';
import '../domain/plan_status.dart';

part 'plan_providers.g.dart';

@Riverpod(keepAlive: true)
PlanRepository planRepository(Ref ref) {
  // Справочник общий, но доступен только вошедшим (RLS): перечитываем после входа.
  ref.watch(currentUserIdProvider);
  return Env.hasSupabase
      ? SupabasePlanRepository(ref.watch(supabaseClientProvider))
      : const DemoPlanRepository();
}

/// Справочник правил плана (специальности в форме визита).
@riverpod
Future<List<CheckupRule>> planRules(Ref ref) =>
    ref.watch(planRepositoryProvider).rules();

@riverpod
Future<PlanOverview> planOverview(Ref ref) async {
  final repo = ref.watch(planRepositoryProvider);
  final now = ref.watch(clockProvider)();
  // Даты последних осмотров считаются из журнала визитов.
  final (rules, visits) = await (
    repo.rules(),
    ref.watch(visitsControllerProvider.future),
  ).wait;
  return buildPlan(rules, lastVisitsByRule(visits), today: now);
}

/// Выбранный фильтр на экране плана; `null` — «Все».
@riverpod
class PlanFilter extends _$PlanFilter {
  @override
  PlanStatus? build() => null;

  void select(PlanStatus? status) => state = status;
}
