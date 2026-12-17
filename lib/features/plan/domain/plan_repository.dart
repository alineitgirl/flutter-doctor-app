import 'checkup_rule.dart';

abstract interface class PlanRepository {
  /// Справочник правил периодичности для пользователя.
  Future<List<CheckupRule>> rules();
}
