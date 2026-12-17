import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/widgets/pill_badge.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/plan_status.dart';
import 'plan_status_style.dart';

/// Бейдж статуса: цвет + иконка + текст (статус не передаётся только цветом).
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final PlanStatus status;

  @override
  Widget build(BuildContext context) => PillBadge(
    icon: status.badgeIcon,
    text: status.label(AppLocalizations.of(context)),
    colors: status.colors(context.tokens),
  );
}
