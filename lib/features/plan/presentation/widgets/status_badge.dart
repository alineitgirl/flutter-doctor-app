import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/plan_status.dart';
import 'plan_status_style.dart';

/// Бейдж статуса: цвет + иконка + текст (статус не передаётся только цветом).
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final PlanStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = status.colors(context.tokens);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Icon(status.badgeIcon, size: 13, color: colors.foreground),
          Text(
            status.label(AppLocalizations.of(context)),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: colors.foreground,
            ),
          ),
        ],
      ),
    );
  }
}
