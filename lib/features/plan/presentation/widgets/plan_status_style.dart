import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/plan_item.dart';
import '../../domain/plan_status.dart';

extension PlanStatusStyle on PlanStatus {
  StatusColors colors(AppTokens tokens) => switch (this) {
    PlanStatus.ok => tokens.statusOk,
    PlanStatus.soon => tokens.statusSoon,
    PlanStatus.overdue => tokens.statusOverdue,
  };

  IconData get badgeIcon => switch (this) {
    PlanStatus.ok => Icons.check_rounded,
    PlanStatus.soon => Icons.schedule_rounded,
    PlanStatus.overdue => Icons.priority_high_rounded,
  };

  String label(AppLocalizations l10n) => switch (this) {
    PlanStatus.ok => l10n.statusOk,
    PlanStatus.soon => l10n.statusSoon,
    PlanStatus.overdue => l10n.statusOverdue,
  };
}

/// Иконка правила по ключу из справочника.
IconData checkupIcon(String iconKey) => switch (iconKey) {
  'therapist' => Icons.medical_services_outlined,
  'eye' => Icons.visibility_outlined,
  'tooth' => Icons.sentiment_satisfied_alt_outlined,
  'drop' => Icons.water_drop_outlined,
  'skin' => Icons.face_outlined,
  'heart' => Icons.monitor_heart_outlined,
  'lungs' => Icons.air_rounded,
  'lab' => Icons.science_outlined,
  'glucose' => Icons.bloodtype_outlined,
  'pressure' => Icons.speed_outlined,
  _ => Icons.local_hospital_outlined,
};

/// Подпись под названием пункта: когда был визит / когда следующий.
///
/// [compact] — без периодичности осмотра (для Главной).
String planItemSubtitle(
  AppLocalizations l10n,
  PlanItem item, {
  bool compact = false,
}) {
  final interval = switch (item.rule.intervalMonths) {
    12 => l10n.planEveryYear,
    6 => l10n.planEveryHalfYear,
    final m => l10n.planEveryMonths(m),
  };

  switch (item.status) {
    case PlanStatus.overdue:
      final when = item.monthsSinceLast == null
          ? l10n.planNoVisits
          : l10n.planLastVisitMonthsAgo(item.monthsSinceLast!);
      return compact ? when : '$when · $interval';
    case PlanStatus.soon:
      final days = item.daysUntilDue!;
      final when = switch (days) {
        0 => l10n.planDueToday,
        < 14 => l10n.planDueInDays(days),
        _ => l10n.planDueInWeeks(days ~/ 7),
      };
      return compact ? when : '$when · $interval';
    case PlanStatus.ok:
      final due = item.nextDue!;
      return l10n.planNextIn('m${due.month}', '${due.year}');
  }
}
