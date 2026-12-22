import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/config/env.dart';
import '../../../core/supabase/supabase_providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../../core/providers/clock_provider.dart';
import '../data/demo_visits_repository.dart';
import '../data/supabase_visits_repository.dart';
import '../domain/visit.dart';
import '../domain/visits_calculator.dart';
import '../domain/visits_repository.dart';

part 'visits_providers.g.dart';

/// Пересоздаётся при смене пользователя, вместе с ним — журнал в памяти.
@Riverpod(keepAlive: true)
VisitsRepository visitsRepository(Ref ref) {
  ref.watch(currentUserIdProvider);
  return Env.hasSupabase
      ? SupabaseVisitsRepository(ref.watch(supabaseClientProvider))
      : DemoVisitsRepository(clock: ref.watch(clockProvider));
}

/// Журнал визитов, отсортированный от новых к старым.
@Riverpod(keepAlive: true)
class VisitsController extends _$VisitsController {
  VisitsRepository get _repo => ref.read(visitsRepositoryProvider);

  @override
  Future<List<Visit>> build() async =>
      sortedByDateDesc(await ref.watch(visitsRepositoryProvider).visits());

  Future<Visit> add(VisitDraft draft) async {
    final visit = await _repo.add(draft);
    final current = await future;
    state = AsyncData(sortedByDateDesc([...current, visit]));
    return visit;
  }

  Future<void> save(Visit visit) async {
    final saved = await _repo.update(visit);
    final current = await future;
    state = AsyncData(
      sortedByDateDesc([for (final v in current) v.id == saved.id ? saved : v]),
    );
  }

  Future<void> delete(String id) async {
    await _repo.delete(id);
    final current = await future;
    state = AsyncData([
      for (final v in current)
        if (v.id != id) v,
    ]);
  }
}

/// Визит по id (для формы редактирования); `null`, если не найден.
@riverpod
Future<Visit?> visitById(Ref ref, String id) async {
  final visits = await ref.watch(visitsControllerProvider.future);
  for (final v in visits) {
    if (v.id == id) return v;
  }
  return null;
}
