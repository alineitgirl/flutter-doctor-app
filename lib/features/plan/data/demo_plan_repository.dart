import '../domain/checkup_rule.dart';
import '../domain/plan_repository.dart';

/// Демо-справочник правил до подключения Supabase.
/// Даты последних визитов берутся из журнала визитов.
class DemoPlanRepository implements PlanRepository {
  const DemoPlanRepository();

  static const _rules = [
    CheckupRule(
      id: 'therapist',
      title: 'Терапевт',
      iconKey: 'therapist',
      intervalMonths: 12,
    ),
    CheckupRule(
      id: 'ophthalmologist',
      title: 'Окулист',
      iconKey: 'eye',
      intervalMonths: 12,
    ),
    CheckupRule(
      id: 'dentist',
      title: 'Стоматолог',
      iconKey: 'tooth',
      intervalMonths: 6,
    ),
    CheckupRule(
      id: 'blood_test',
      title: 'Анализ крови',
      iconKey: 'drop',
      intervalMonths: 12,
    ),
    CheckupRule(
      id: 'dermatologist',
      title: 'Дерматолог',
      iconKey: 'skin',
      intervalMonths: 12,
    ),
    CheckupRule(id: 'ecg', title: 'ЭКГ', iconKey: 'heart', intervalMonths: 12),
    CheckupRule(
      id: 'fluorography',
      title: 'Флюорография',
      iconKey: 'lungs',
      intervalMonths: 12,
    ),
    CheckupRule(
      id: 'gynecologist',
      title: 'Гинеколог',
      iconKey: 'specialist',
      intervalMonths: 12,
    ),
    CheckupRule(
      id: 'urine_test',
      title: 'Анализ мочи',
      iconKey: 'lab',
      intervalMonths: 12,
    ),
    CheckupRule(
      id: 'glucose',
      title: 'Глюкоза крови',
      iconKey: 'glucose',
      intervalMonths: 12,
    ),
    CheckupRule(
      id: 'blood_pressure',
      title: 'Давление',
      iconKey: 'pressure',
      intervalMonths: 6,
    ),
  ];

  @override
  Future<List<CheckupRule>> rules() async => _rules;
}
