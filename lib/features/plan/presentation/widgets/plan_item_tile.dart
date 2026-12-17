import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/plan_item.dart';
import 'plan_status_style.dart';
import 'status_badge.dart';

/// Строка пункта плана: иконка, название, подпись и бейдж статуса.
class PlanItemTile extends StatelessWidget {
  const PlanItemTile({super.key, required this.item, this.compact = false});

  final PlanItem item;

  /// Короткая подпись без периодичности (для Главной).
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final colors = item.status.colors(tokens);

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          spacing: 12,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: colors.background,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                checkupIcon(item.rule.iconKey),
                size: 20,
                color: colors.foreground,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    item.rule.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    planItemSubtitle(
                      AppLocalizations.of(context),
                      item,
                      compact: compact,
                    ),
                    style: TextStyle(fontSize: 13, color: tokens.textSecondary),
                  ),
                ],
              ),
            ),
            StatusBadge(status: item.status),
          ],
        ),
      ),
    );
  }
}
