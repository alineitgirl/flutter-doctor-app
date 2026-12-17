import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/dose_slot.dart';

/// Строка дозы: время, название с дозировкой и действие справа.
class DoseRow extends StatelessWidget {
  const DoseRow({
    super.key,
    required this.slot,
    required this.canMark,
    required this.onToggle,
  });

  final DoseSlot slot;

  /// Можно ли отмечать приём (сегодня и прошлые дни, не будущие).
  final bool canMark;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final med = slot.medication;
    final subtitle = [med.dosage, ?med.instruction].join(' · ');

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          spacing: 12,
          children: [
            SizedBox(
              width: 48,
              child: Text(
                slot.time.label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: tokens.textSecondary,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    med.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 13, color: tokens.textSecondary),
                  ),
                ],
              ),
            ),
            if (slot.taken)
              _TakenButton(onPressed: canMark ? onToggle : null)
            else if (canMark)
              _MarkButton(onPressed: onToggle),
          ],
        ),
      ),
    );
  }
}

class _TakenButton extends StatelessWidget {
  const _TakenButton({required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.tokens.statusOk;

    return IconButton(
      onPressed: onPressed,
      tooltip: AppLocalizations.of(context).medsTakenUndo,
      style: IconButton.styleFrom(
        backgroundColor: colors.background,
        disabledBackgroundColor: colors.background,
        foregroundColor: colors.foreground,
        disabledForegroundColor: colors.foreground,
        fixedSize: const Size(44, 44),
      ),
      icon: const Icon(Icons.check_rounded, size: 22),
    );
  }
}

class _MarkButton extends StatelessWidget {
  const _MarkButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(22);

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onPressed,
        borderRadius: radius,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: radius,
            gradient: const LinearGradient(
              colors: [AppColors.navy, AppColors.blue],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.link.withValues(alpha: 0.36),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                widthFactor: 1,
                child: Text(
                  AppLocalizations.of(context).medsMark,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
