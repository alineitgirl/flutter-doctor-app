import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/config/env.dart';
import '../../../core/supabase/supabase_providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../../core/providers/clock_provider.dart';
import '../../../core/utils/date_utils.dart';
import '../data/demo_meds_repository.dart';
import '../data/supabase_meds_repository.dart';
import '../domain/dose_slot.dart';
import '../domain/intake_mark.dart';
import '../domain/medication.dart';
import '../domain/meds_calculator.dart';
import '../domain/meds_repository.dart';

part 'meds_providers.g.dart';

typedef MedsState = ({List<Medication> meds, List<IntakeMark> marks});

/// Пересоздаётся при смене пользователя, вместе с ним — данные в памяти.
@Riverpod(keepAlive: true)
MedsRepository medsRepository(Ref ref) {
  ref.watch(currentUserIdProvider);
  return Env.hasSupabase
      ? SupabaseMedsRepository(ref.watch(supabaseClientProvider))
      : DemoMedsRepository(clock: ref.watch(clockProvider));
}

/// Лекарства и отметки приёма; изменения сначала применяются локально.
@Riverpod(keepAlive: true)
class MedsController extends _$MedsController {
  @override
  Future<MedsState> build() async {
    final repo = ref.watch(medsRepositoryProvider);
    final today = dateOnly(ref.watch(clockProvider)());
    final (meds, marks) = await (
      repo.medications(),
      repo.marks(
        from: today.subtract(const Duration(days: 365)),
        to: today.add(const Duration(days: 365)),
      ),
    ).wait;
    return (meds: meds, marks: marks);
  }

  /// Переключает отметку приёма. При ошибке возвращает прежнее состояние
  /// и пробрасывает исключение, чтобы экран показал сообщение.
  Future<void> toggleTaken(DoseSlot slot) async {
    final current = state.value;
    if (current == null) return;

    final mark = IntakeMark(
      medicationId: slot.medication.id,
      date: slot.date,
      time: slot.time,
    );
    final taken = !slot.taken;
    state = AsyncData((
      meds: current.meds,
      marks: taken
          ? [...current.marks, mark]
          : [
              for (final m in current.marks)
                if (m != mark) m,
            ],
    ));

    try {
      await ref
          .read(medsRepositoryProvider)
          .setTaken(
            medicationId: mark.medicationId,
            date: mark.date,
            time: mark.time,
            taken: taken,
          );
    } catch (_) {
      state = AsyncData(current);
      rethrow;
    }
  }

  Future<void> add(MedicationDraft draft) async {
    final med = await ref.read(medsRepositoryProvider).addMedication(draft);
    final current = await future;
    state = AsyncData((meds: [...current.meds, med], marks: current.marks));
  }
}

/// День, выбранный в полосе недели; по умолчанию сегодня.
@riverpod
class SelectedMedsDay extends _$SelectedMedsDay {
  @override
  DateTime build() => dateOnly(ref.watch(clockProvider)());

  void select(DateTime day) => state = dateOnly(day);
}

/// Ближайшая непринятая доза — для карточки на Главной.
@riverpod
Future<DoseSlot?> upcomingDose(Ref ref) async {
  final state = await ref.watch(medsControllerProvider.future);
  return nextDose(state.meds, state.marks, ref.watch(clockProvider)());
}
