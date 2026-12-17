import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_tokens.dart';
import '../../../core/widgets/care_index_ring.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/gradient_header.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/plan_item.dart';
import '../domain/plan_status.dart';
import 'plan_providers.dart';
import 'widgets/plan_item_tile.dart';
import 'widgets/plan_status_style.dart';

/// 04 · План осмотров.
class PlanScreen extends ConsumerWidget {
  const PlanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(planOverviewProvider);

    return Scaffold(
      body: overview.when(
        data: (plan) => _PlanContent(plan: plan),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) =>
            _ErrorView(onRetry: () => ref.invalidate(planOverviewProvider)),
      ),
    );
  }
}

class _PlanContent extends ConsumerWidget {
  const _PlanContent({required this.plan});

  final PlanOverview plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final filter = ref.watch(planFilterProvider);
    final sections = [
      for (final status in PlanStatus.values)
        if (filter == null || filter == status) (status, plan.byStatus(status)),
    ].where((s) => s.$2.isNotEmpty).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(plan: plan),
        _FilterBar(selected: filter),
        Expanded(
          child: sections.isEmpty
              ? Center(
                  child: Text(
                    l10n.planEmpty,
                    style: TextStyle(color: context.tokens.textSecondary),
                  ),
                )
              : ListView(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    6,
                    20,
                    16 + MediaQuery.paddingOf(context).bottom,
                  ),
                  children: [
                    for (final (status, items) in sections) ...[
                      _SectionTitle(status.label(l10n)),
                      GlassCard(
                        child: Column(
                          children: [
                            for (final (i, item) in items.indexed) ...[
                              if (i > 0)
                                Divider(
                                  height: 1,
                                  color: AppColors.shadow.withValues(
                                    alpha: 0.09,
                                  ),
                                ),
                              PlanItemTile(item: item),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.plan});

  final PlanOverview plan;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return GradientHeader(
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  l10n.screenPlan,
                  style: const TextStyle(
                    fontSize: 26,
                    height: 32 / 26,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.26,
                  ),
                ),
                Text(
                  l10n.planOkOf(plan.okCount, plan.total),
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.onBrandMuted,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.screenVisits,
            onPressed: () => context.go(AppRoutes.visits),
            style: IconButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.15),
              side: BorderSide(color: Colors.white.withValues(alpha: 0.34)),
              minimumSize: const Size(46, 46),
            ),
            icon: const Icon(Icons.history_rounded, color: Colors.white),
          ),
          CareIndexRing(
            percent: plan.careIndex,
            semanticsLabel: l10n.careIndexSemantics(plan.careIndex),
            size: 58,
            strokeWidth: 6,
            trackColor: Colors.white.withValues(alpha: 0.25),
            color: Colors.white,
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterBar extends ConsumerWidget {
  const _FilterBar({required this.selected});

  final PlanStatus? selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(planFilterProvider.notifier);
    final options = <(PlanStatus?, String)>[
      (null, l10n.planFilterAll),
      for (final s in PlanStatus.values) (s, s.label(l10n)),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 6),
      child: Row(
        spacing: 8,
        children: [
          for (final (status, label) in options)
            _FilterChip(
              key: Key('plan-filter-${status?.name ?? 'all'}'),
              label: label,
              selected: status == selected,
              onTap: () => notifier.select(status),
            ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(22);

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: selected
                  ? const LinearGradient(
                      colors: [AppColors.navy, AppColors.blue],
                    )
                  : null,
              color: selected ? null : Colors.white.withValues(alpha: 0.75),
              border: Border.all(
                color: Colors.white.withValues(alpha: selected ? 0.3 : 0.92),
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
      child: Semantics(
        header: true,
        child: Text(
          text.toUpperCase(),
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
            color: context.tokens.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          Text(l10n.commonLoadError),
          FilledButton(onPressed: onRetry, child: Text(l10n.commonRetry)),
        ],
      ),
    );
  }
}
