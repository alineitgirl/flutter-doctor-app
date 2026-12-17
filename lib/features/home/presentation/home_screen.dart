import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_tokens.dart';
import '../../../core/providers/clock_provider.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/greeting.dart';
import '../../../core/widgets/care_index_ring.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/gradient_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../meds/domain/dose_slot.dart';
import '../../meds/presentation/meds_providers.dart';
import '../../plan/domain/plan_item.dart';
import '../../plan/presentation/plan_providers.dart';
import '../../plan/presentation/widgets/plan_item_tile.dart';

/// Сколько карточки индекса остаётся ниже градиентной шапки.
const _cardTail = 50.0;

/// 03 · Главная.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(planOverviewProvider);
    final dose = ref.watch(upcomingDoseProvider);
    void retryPlan() => ref.invalidate(planOverviewProvider);

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.only(
          bottom: 16 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          // Карточка индекса заходит на шапку, как на макете: градиент
          // лежит фоном и заканчивается за _cardTail до низа карточки.
          Stack(
            children: [
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                bottom: _cardTail,
                child: GradientBackground(),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _HomeHeader(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: plan.when(
                      data: (p) => _CareIndexCard(plan: p),
                      loading: () => const _Skeleton(height: 132),
                      error: (_, _) => _InlineError(onRetry: retryPlan),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 14),
                plan.when(
                  data: (p) => _AttentionSection(items: p.items.take(3)),
                  loading: () => const _Skeleton(height: 200),
                  error: (_, _) => const SizedBox.shrink(),
                ),
                ...dose.when(
                  data: (slot) => [
                    if (slot != null) ...[
                      const SizedBox(height: 14),
                      _SectionTitle(AppLocalizations.of(context).homeNextDose),
                      _NextDoseCard(slot: slot),
                    ],
                  ],
                  loading: () => const [],
                  error: (_, _) => [
                    const SizedBox(height: 14),
                    _InlineError(
                      onRetry: () => ref.invalidate(medsControllerProvider),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeHeader extends ConsumerWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final greeting = switch (greetingPeriod(ref.watch(clockProvider)())) {
      GreetingPeriod.morning => l10n.homeGreetingMorning,
      GreetingPeriod.day => l10n.homeGreetingDay,
      GreetingPeriod.evening => l10n.homeGreetingEvening,
      GreetingPeriod.night => l10n.homeGreetingNight,
    };

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.paddingOf(context).top + 20,
        20,
        28,
      ),
      child: OnBrand(
        child: Row(
          spacing: 12,
          children: [
            // TODO(profile): инициал и имя пользователя после фичи профиля.
            Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.goldLight, AppColors.gold],
                ),
              ),
              child: const CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.navy,
                child: Icon(Icons.person_outline_rounded, color: Colors.white),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    greeting,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onBrandMuted,
                    ),
                  ),
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.homeTitle,
                      style: const TextStyle(
                        fontSize: 24,
                        height: 30 / 24,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CareIndexCard extends StatelessWidget {
  const _CareIndexCard({required this.plan});

  final PlanOverview plan;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: Row(
        spacing: 18,
        children: [
          CareIndexRing(
            percent: plan.careIndex,
            semanticsLabel: l10n.careIndexSemantics(plan.careIndex),
            trackColor: AppColors.ringTrack,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.navy, AppColors.blue, AppColors.sky],
              stops: [0, 0.6, 1],
            ),
            textStyle: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.46,
              color: AppColors.textPrimary,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  l10n.homeCareIndex.toUpperCase(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                    color: context.tokens.textSecondary,
                  ),
                ),
                Text(
                  l10n.homePlanOkOf(plan.okCount, plan.total),
                  style: const TextStyle(
                    fontSize: 16,
                    height: 22 / 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: () => context.go(AppRoutes.plan),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    alignment: Alignment.centerLeft,
                  ),
                  child: Text('${l10n.homeOpenPlan} →'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AttentionSection extends StatelessWidget {
  const _AttentionSection({required this.items});

  final Iterable<PlanItem> items;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: _SectionTitle(l10n.homeAttention, padded: false)),
            TextButton(
              onPressed: () => context.go(AppRoutes.plan),
              child: Text(l10n.homeSeeAll),
            ),
          ],
        ),
        GlassCard(
          child: Column(
            children: [
              for (final (i, item) in items.indexed) ...[
                if (i > 0)
                  Divider(
                    height: 1,
                    color: AppColors.shadow.withValues(alpha: 0.09),
                  ),
                PlanItemTile(item: item, compact: true),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _NextDoseCard extends ConsumerWidget {
  const _NextDoseCard({required this.slot});

  final DoseSlot slot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final today = dateOnly(ref.watch(clockProvider)());
    final when = slot.date == today
        ? l10n.homeDoseToday(slot.time.label)
        : l10n.homeDoseTomorrow(slot.time.label);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: tokens.brandGradient,
        borderRadius: BorderRadius.circular(tokens.cardRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyDeep.withValues(alpha: 0.3),
            blurRadius: 30,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Row(
        spacing: 12,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white.withValues(alpha: 0.34)),
            ),
            child: const Icon(Icons.medication_outlined, color: Colors.white),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  slot.medication.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                Text(
                  when,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.onBrandMuted,
                  ),
                ),
              ],
            ),
          ),
          FilledButton(
            onPressed: () => _mark(context, ref),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.navy,
              minimumSize: const Size(44, 44),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              textStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
            child: Text(l10n.medsMark),
          ),
        ],
      ),
    );
  }

  Future<void> _mark(BuildContext context, WidgetRef ref) async {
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
  const _SectionTitle(this.text, {this.padded = true});

  final String text;
  final bool padded;

  @override
  Widget build(BuildContext context) {
    final title = Semantics(
      header: true,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.18,
        ),
      ),
    );
    return padded
        ? Padding(padding: const EdgeInsets.only(bottom: 10), child: title)
        : title;
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) =>
      GlassCard(child: SizedBox(height: height));
}

class _InlineError extends StatelessWidget {
  const _InlineError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return GlassCard(
      padding: const EdgeInsets.fromLTRB(16, 6, 6, 6),
      child: Row(
        children: [
          Expanded(child: Text(l10n.commonLoadError)),
          TextButton(onPressed: onRetry, child: Text(l10n.commonRetry)),
        ],
      ),
    );
  }
}
