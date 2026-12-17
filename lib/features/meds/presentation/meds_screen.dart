import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_tokens.dart';
import '../../../core/providers/clock_provider.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/gradient_header.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/dose_slot.dart';
import '../domain/meds_calculator.dart';
import 'meds_providers.dart';
import 'widgets/course_card.dart';
import 'widgets/dose_row.dart';
import 'widgets/week_strip.dart';

/// 11 · Лекарства.
class MedsScreen extends ConsumerWidget {
  const MedsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meds = ref.watch(medsControllerProvider);

    return Scaffold(
      body: meds.when(
        data: (state) => _MedsContent(state: state),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) =>
            ErrorView(onRetry: () => ref.invalidate(medsControllerProvider)),
      ),
      floatingActionButton: meds.hasValue ? const _AddFab() : null,
    );
  }
}

class _MedsContent extends ConsumerWidget {
  const _MedsContent({required this.state});

  final MedsState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final today = dateOnly(ref.watch(clockProvider)());
    final selected = ref.watch(selectedMedsDayProvider);

    final todayDoses = dosesForDay(state.meds, state.marks, today);
    final dayDoses = selected == today
        ? todayDoses
        : dosesForDay(state.meds, state.marks, selected);
    final canMark = !selected.isAfter(today);
    final courses = [
      for (final med in state.meds)
        if (med.isCourse && isActiveOn(med, today))
          (med, courseProgress(med, today)!),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GradientHeader(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.screenMeds,
                style: const TextStyle(
                  fontSize: 26,
                  height: 32 / 26,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.26,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.medsTakenToday(
                  todayDoses.where((d) => d.taken).length,
                  todayDoses.length,
                ),
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.onBrandMuted,
                ),
              ),
              const SizedBox(height: 14),
              WeekStrip(
                selected: selected,
                onSelected: ref.read(selectedMedsDayProvider.notifier).select,
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              20,
              16,
              20,
              96 + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              _SectionTitle(
                selected == today
                    ? l10n.medsToday
                    : _dayTitle(context, selected),
              ),
              if (dayDoses.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    l10n.medsNoDoses,
                    style: TextStyle(color: context.tokens.textSecondary),
                  ),
                )
              else
                GlassCard(
                  child: Column(
                    children: [
                      for (final (i, slot) in dayDoses.indexed) ...[
                        if (i > 0)
                          Divider(
                            height: 1,
                            color: AppColors.shadow.withValues(alpha: 0.09),
                          ),
                        DoseRow(
                          slot: slot,
                          canMark: canMark,
                          onToggle: () => _toggle(context, ref, slot),
                        ),
                      ],
                    ],
                  ),
                ),
              if (courses.isNotEmpty) ...[
                const SizedBox(height: 6),
                _SectionTitle(l10n.medsCourses),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final width = (constraints.maxWidth - 10) / 2;
                    return Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        for (final (med, progress) in courses)
                          SizedBox(
                            width: width,
                            child: CourseCard(
                              medication: med,
                              progress: progress,
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  String _dayTitle(BuildContext context, DateTime day) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final s = DateFormat.MMMMEEEEd(locale).format(day);
    return s[0].toUpperCase() + s.substring(1);
  }

  Future<void> _toggle(
    BuildContext context,
    WidgetRef ref,
    DoseSlot slot,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context).commonSaveError;
    try {
      await ref.read(medsControllerProvider.notifier).toggleTaken(slot);
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Semantics(
        header: true,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.18,
          ),
        ),
      ),
    );
  }
}

class _AddFab extends StatelessWidget {
  const _AddFab();

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(22);
    final label = AppLocalizations.of(context).medsAdd;

    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            key: const Key('meds-add'),
            onTap: () => context.push(AppRoutes.newMedication),
            borderRadius: radius,
            child: Ink(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                borderRadius: radius,
                gradient: const LinearGradient(
                  colors: [AppColors.navy, AppColors.blue],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.link.withValues(alpha: 0.48),
                    blurRadius: 32,
                    offset: const Offset(0, 16),
                  ),
                ],
              ),
              child: const Icon(
                Icons.add_rounded,
                size: 30,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
