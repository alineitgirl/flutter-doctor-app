import 'dose_time.dart';
import 'intake_mark.dart';
import 'medication.dart';

abstract interface class MedsRepository {
  Future<List<Medication>> medications();

  /// Отметки приёма за период [from]..[to] включительно.
  Future<List<IntakeMark>> marks({
    required DateTime from,
    required DateTime to,
  });

  Future<Medication> addMedication(MedicationDraft draft);

  /// Ставит или снимает отметку приёма дозы.
  Future<void> setTaken({
    required String medicationId,
    required DateTime date,
    required DoseTime time,
    required bool taken,
  });
}
