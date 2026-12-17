import '../../../core/utils/date_utils.dart';
import '../domain/dose_time.dart';
import '../domain/intake_mark.dart';
import '../domain/medication.dart';
import '../domain/meds_calculator.dart';
import '../domain/meds_repository.dart';

/// Демо-данные до подключения Supabase; изменения живут в памяти.
///
/// Даты считаются от текущего дня, чтобы картина совпадала с макетом:
/// сегодня принято 2 из 3, курсы D3 (18 из 30 дней) и магний (7 из 14).
class DemoMedsRepository implements MedsRepository {
  DemoMedsRepository({required this.clock}) {
    final today = dateOnly(clock());
    DateTime daysAgo(int d) => today.subtract(Duration(days: d));

    _meds.addAll([
      Medication(
        id: 'vitamin-d3',
        name: 'Витамин D3',
        dosage: '1 капсула',
        instruction: 'после еды',
        times: const [DoseTime(9, 0)],
        startDate: daysAgo(18),
        durationDays: 30,
      ),
      Medication(
        id: 'omega-3',
        name: 'Омега-3',
        dosage: '1 капсула',
        instruction: 'с обедом',
        times: const [DoseTime(14, 0)],
        startDate: daysAgo(60),
      ),
      Medication(
        id: 'magnesium-b6',
        name: 'Магний B6',
        dosage: '2 таблетки',
        instruction: 'перед сном',
        times: const [DoseTime(21, 0)],
        startDate: daysAgo(7),
        durationDays: 14,
      ),
    ]);

    // Прошедшие дни текущей недели приняты полностью.
    for (
      var day = daysAgo(today.weekday - 1);
      day.isBefore(today);
      day = day.add(const Duration(days: 1))
    ) {
      for (final slot in dosesForDay(_meds, const [], day)) {
        _marks.add(
          IntakeMark(
            medicationId: slot.medication.id,
            date: day,
            time: slot.time,
          ),
        );
      }
    }
    _marks.addAll([
      IntakeMark(
        medicationId: 'vitamin-d3',
        date: today,
        time: const DoseTime(9, 0),
      ),
      IntakeMark(
        medicationId: 'omega-3',
        date: today,
        time: const DoseTime(14, 0),
      ),
    ]);
  }

  final DateTime Function() clock;
  final List<Medication> _meds = [];
  final Set<IntakeMark> _marks = {};
  int _nextId = 1;

  @override
  Future<List<Medication>> medications() async => List.unmodifiable(_meds);

  @override
  Future<List<IntakeMark>> marks({
    required DateTime from,
    required DateTime to,
  }) async {
    final start = dateOnly(from), end = dateOnly(to);
    return [
      for (final m in _marks)
        if (!m.date.isBefore(start) && !m.date.isAfter(end)) m,
    ];
  }

  @override
  Future<Medication> addMedication(MedicationDraft draft) async {
    final med = Medication(
      id: 'demo-${_nextId++}',
      name: draft.name,
      dosage: draft.dosage,
      instruction: draft.instruction,
      times: [...draft.times]..sort(),
      startDate: dateOnly(draft.startDate),
      durationDays: draft.durationDays,
    );
    _meds.add(med);
    return med;
  }

  @override
  Future<void> setTaken({
    required String medicationId,
    required DateTime date,
    required DoseTime time,
    required bool taken,
  }) async {
    final mark = IntakeMark(
      medicationId: medicationId,
      date: dateOnly(date),
      time: time,
    );
    taken ? _marks.add(mark) : _marks.remove(mark);
  }
}
