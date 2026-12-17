import 'checkup_record.dart';
import 'checkup_rule.dart';

abstract interface class PlanRepository {
  /// Справочник правил периодичности для пользователя.
  Future<List<CheckupRule>> rules();

  /// Даты последних визитов по правилам.
  Future<List<CheckupRecord>> records();
}
