import '../domain/checkup_record.dart';
import '../domain/checkup_rule.dart';
import '../../../core/utils/date_utils.dart';
import '../domain/plan_repository.dart';

/// Демо-данные до подключения Supabase. Даты визитов считаются от текущей
/// даты, чтобы картина совпадала с макетом: 1 просрочен, 1 скоро, 9 в порядке.
class DemoPlanRepository implements PlanRepository {
  DemoPlanRepository({required this.clock});

  final DateTime Function() clock;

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

  @override
  Future<List<CheckupRecord>> records() async {
    final today = dateOnly(clock());
    DateTime monthsAgo(int m) => addMonths(today, -m);

    return [
      CheckupRecord(ruleId: 'therapist', lastDoneAt: monthsAgo(8)),
      CheckupRecord(ruleId: 'ophthalmologist', lastDoneAt: monthsAgo(14)),
      // Срок через 14 дней → «скоро».
      CheckupRecord(
        ruleId: 'dentist',
        lastDoneAt: monthsAgo(6).add(const Duration(days: 14)),
      ),
      CheckupRecord(ruleId: 'blood_test', lastDoneAt: monthsAgo(9)),
      CheckupRecord(ruleId: 'dermatologist', lastDoneAt: monthsAgo(4)),
      CheckupRecord(ruleId: 'ecg', lastDoneAt: monthsAgo(5)),
      CheckupRecord(ruleId: 'fluorography', lastDoneAt: monthsAgo(3)),
      CheckupRecord(ruleId: 'gynecologist', lastDoneAt: monthsAgo(6)),
      CheckupRecord(ruleId: 'urine_test', lastDoneAt: monthsAgo(9)),
      CheckupRecord(ruleId: 'glucose', lastDoneAt: monthsAgo(7)),
      CheckupRecord(ruleId: 'blood_pressure', lastDoneAt: monthsAgo(2)),
    ];
  }
}
