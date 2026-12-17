import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/medication.dart';
import '../../domain/meds_calculator.dart';

/// Карточка курса: длительность, прогресс и сколько осталось.
class CourseCard extends StatelessWidget {
  const CourseCard({
    super.key,
    required this.medication,
    required this.progress,
  });

  final Medication medication;
  final CourseProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final percent = (progress.fraction * 100).round();

    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          Text(
            medication.name,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          Text(
            l10n.medsCourseDays(medication.durationDays!),
            style: TextStyle(fontSize: 13, color: tokens.textSecondary),
          ),
          Semantics(
            label: l10n.medsCourseProgressSemantics(percent),
            excludeSemantics: true,
            child: _ProgressBar(fraction: progress.fraction),
          ),
          Text(
            l10n.medsDaysLeft(progress.remainingDays),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.link,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.fraction});

  final double fraction;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: SizedBox(
        height: 8,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.navy.withValues(alpha: 0.12),
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: fraction.clamp(0, 1),
              heightFactor: 1,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(4)),
                  gradient: LinearGradient(
                    colors: [AppColors.navy, AppColors.sky],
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
