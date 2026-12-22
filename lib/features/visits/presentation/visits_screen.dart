import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_tokens.dart';
import '../../../core/providers/clock_provider.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/glass_top_bar.dart';
import '../../../core/widgets/gradient_fab.dart';
import '../../../core/widgets/pill_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/visit.dart';
import '../domain/visits_calculator.dart';
import 'visits_providers.dart';

/// 05 · Журнал визитов.
class VisitsScreen extends ConsumerWidget {
  const VisitsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visits = ref.watch(visitsControllerProvider);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlassTopBar(
              title: l10n.screenVisits,
              fallbackLocation: AppRoutes.plan,
            ),
            Expanded(
              child: visits.when(
                data: (list) => _VisitsList(visits: list),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => ErrorView(
                  error: e,
                  onRetry: () => ref.invalidate(visitsControllerProvider),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: visits.hasValue
          ? GradientFab(
              key: const Key('visits-add'),
              label: l10n.visitsAdd,
              onPressed: () => context.push(AppRoutes.newVisit),
              bottomInset: GradientFab.navInset(context),
            )
          : null,
    );
  }
}

class _VisitsList extends ConsumerWidget {
  const _VisitsList({required this.visits});

  final List<Visit> visits;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final stats = visitStats(visits, ref.watch(clockProvider)());
    // Место под плавающую навигацию и FAB.
    final bottom = 16 + MediaQuery.paddingOf(context).bottom + 72;

    return ListView(
      padding: EdgeInsets.fromLTRB(20, 12, 20, bottom),
      children: [
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: _StatTile(
                value: stats.lastYear,
                label: l10n.visitsPerYear(stats.lastYear),
                accent: true,
              ),
            ),
            Expanded(
              child: _StatTile(
                value: stats.withDocuments,
                label: l10n.visitsWithDocuments,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (visits.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Text(
              l10n.visitsEmpty,
              textAlign: TextAlign.center,
              style: TextStyle(color: context.tokens.textSecondary),
            ),
          ),
        for (final (i, visit) in visits.indexed)
          _TimelineEntry(visit: visit, isLast: i == visits.length - 1),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.value,
    required this.label,
    this.accent = false,
  });

  final int value;
  final String label;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$value',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: accent ? Colors.white : AppColors.textPrimary,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: accent ? AppColors.onBrandMuted : tokens.textSecondary,
            ),
          ),
        ],
      ),
    );

    if (!accent) return GlassCard(padding: EdgeInsets.zero, child: content);
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: tokens.brandGradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyDeep.withValues(alpha: 0.28),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: content,
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({required this.visit, required this.isLast});

  final Visit visit;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final local = visit.date.toLocal();
    final conclusion = visit.conclusion;
    final clinic = visit.clinic;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (!isLast)
            Positioned(
              left: 26,
              top: 56,
              bottom: -14,
              width: 2,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.timeline,
                      AppColors.timeline.withValues(alpha: 0.2),
                    ],
                  ),
                ),
              ),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              _DateBadge(date: local, locale: locale),
              Expanded(
                child: Semantics(
                  button: true,
                  label: DateFormat.yMMMMd(locale).format(local),
                  child: Material(
                    type: MaterialType.transparency,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(tokens.cardRadius),
                      onTap: () => context.push(AppRoutes.editVisit(visit.id)),
                      child: GlassCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 6,
                          children: [
                            Text(
                              visit.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            if (clinic != null)
                              Row(
                                spacing: 6,
                                children: [
                                  Icon(
                                    Icons.place_outlined,
                                    size: 15,
                                    color: tokens.textSecondary,
                                  ),
                                  Expanded(
                                    child: Text(
                                      clinic,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: tokens.textSecondary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            if (conclusion != null)
                              Text(
                                conclusion,
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 20 / 14,
                                ),
                              ),
                            if (visit.attachments.isNotEmpty)
                              PillBadge(
                                icon: Icons.attach_file_rounded,
                                text: l10n.visitsAttachments(
                                  visit.attachments.length,
                                ),
                                colors: const StatusColors(
                                  background: AppColors.linkSoft,
                                  foreground: AppColors.link,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DateBadge extends StatelessWidget {
  const _DateBadge({required this.date, required this.locale});

  final DateTime date;
  final String locale;

  @override
  Widget build(BuildContext context) {
    // «окт.» → «окт», как на макете.
    final month = DateFormat.MMM(locale).format(date).replaceAll('.', '');

    return ExcludeSemantics(
      child: Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(19),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.navy, AppColors.blue],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.link.withValues(alpha: 0.36),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              DateFormat('dd').format(date),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                height: 20 / 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              month,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
