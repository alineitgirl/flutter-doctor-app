import 'visit.dart';

abstract interface class VisitsRepository {
  Future<List<Visit>> visits();

  Future<Visit> add(VisitDraft draft);

  Future<Visit> update(Visit visit);

  Future<void> delete(String id);
}
