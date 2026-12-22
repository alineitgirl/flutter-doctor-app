import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_tokens.dart';
import '../../../core/providers/clock_provider.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/glass_top_bar.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/lab_indicator.dart';
import '../domain/lab_measurement.dart';
import '../domain/labs_calculator.dart';
import 'add_measurement_sheet.dart';
import 'labs_providers.dart';
import 'widgets/indicator_chart.dart';
import 'widgets/lab_format.dart';

/// 07 · Динамика показателя.
class IndicatorScreen extends ConsumerWidget {
  const IndicatorScreen({super.key, required this.indicatorId});

  final String indicatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final details = ref.watch(indicatorDetailsProvider(indicatorId));
    final indicator = details.value?.indicator;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlassTopBar(
              title: indicator?.name ?? l10n.screenIndicator,
              fallbackLocation: AppRoutes.labs,
              action: indicator == null
                  ? null
                  : GlassIconButton(
                      icon: Icons.add_rounded,
                      label: l10n.indicatorAddValue,
                      onPressed: () =>
                          showAddMeasurementSheet(context, indicator),
                    ),
            ),
            Expanded(
              child: details.when(
                data: (d) => d == null
                    ? Center(child: Text(l10n.indicatorNotFound))
                    : _IndicatorContent(
                        indicator: d.indicator,
                        series: d.series,
                      ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => ErrorView(
                  error: e,
                  onRetry: () => ref.invalidate(labsControllerProvider),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IndicatorContent extends ConsumerWidget {
  const _IndicatorContent({required this.indicator, required this.series});

  final LabIndicator indicator;

  /// Вся история, по возрастанию даты.
  final List<LabMeasurement> series;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final period = ref.watch(selectedLabPeriodProvider);
    final visible = inPeriod(series, period, ref.watch(clockProvider)());
    final latest = series.isEmpty ? null : series.last;
    final latestFlag = latest == null
        ? null
        : rangeFlag(latest.value, indicator);

    return ListView(
      padding: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        16 + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        if (latest != null) ...[
          _LatestCard(indicator: indicator, latest: latest),
          const SizedBox(height: 12),
        ],
        GlassCard(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              _PeriodSelector(selected: period),
              if (visible.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  child: Text(
                    l10n.indicatorNoData,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: tokens.textSecondary),
                  ),
                )
              else
                IndicatorChart(indicator: indicator, series: visible),
            ],
          ),
        ),
        if (visible.isNotEmpty) ...[
          const SizedBox(height: 12),
          _ValuesList(indicator: indicator, values: visible.reversed.toList()),
        ],
        if (latestFlag != null && latestFlag != RangeFlag.normal) ...[
          const SizedBox(height: 12),
          _HintCard(
            text: latestFlag == RangeFlag.low
                ? l10n.indicatorHintLow
                : l10n.indicatorHintHigh,
          ),
        ],
      ],
    );
  }
}

class _LatestCard extends StatelessWidget {
  const _LatestCard({required this.indicator, required this.latest});

  final LabIndicator indicator;
  final LabMeasurement latest;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        gradient: context.tokens.brandGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyDeep.withValues(alpha: 0.3),
            blurRadius: 32,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.indicatorLatest(shortLabDate(latest.takenAt, locale)),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onBrandMuted,
                  ),
                ),
                Text.rich(
                  TextSpan(
                    text: formatLabValue(latest.value, locale),
                    children: [
                      TextSpan(
                        text: ' ${indicator.unit}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    height: 48 / 42,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.84,
                  ),
                ),
              ],
            ),
          ),
          RangeBadge(flag: rangeFlag(latest.value, indicator), onBrand: true),
        ],
      ),
    );
  }
}

class _PeriodSelector extends ConsumerWidget {
  const _PeriodSelector({required this.selected});

  final LabPeriod selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    String label(LabPeriod p) => switch (p) {
      LabPeriod.months3 => l10n.labPeriod3m,
      LabPeriod.months6 => l10n.labPeriod6m,
      LabPeriod.year => l10n.labPeriodYear,
      LabPeriod.all => l10n.labPeriodAll,
    };

    return Semantics(
      label: l10n.indicatorPeriod,
      container: true,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.navy.withValues(alpha: 0.09),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          spacing: 4,
          children: [
            for (final p in LabPeriod.values)
              Expanded(
                child: Semantics(
                  selected: p == selected,
                  button: true,
                  child: Material(
                    color: p == selected ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                    elevation: p == selected ? 2 : 0,
                    shadowColor: AppColors.shadow.withValues(alpha: 0.3),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => ref
                          .read(selectedLabPeriodProvider.notifier)
                          .select(p),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 44),
                        child: Center(
                          child: Text(
                            label(p),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: p == selected
                                  ? AppColors.link
                                  : tokens.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ValuesList extends StatelessWidget {
  const _ValuesList({required this.indicator, required this.values});

  final LabIndicator indicator;

  /// Новые сверху.
  final List<LabMeasurement> values;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.MMMMd(locale);

    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      child: Column(
        children: [
          for (final (i, m) in values.indexed) ...[
            if (i > 0)
              Divider(
                height: 1,
                color: AppColors.shadow.withValues(alpha: 0.09),
              ),
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: Text(
                      dateFormat.format(m.takenAt.toLocal()),
                      style: TextStyle(
                        fontSize: 14,
                        color: tokens.textSecondary,
                      ),
                    ),
                  ),
                  Text(
                    '${formatLabValue(m.value, locale)} ${indicator.unit}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Flexible(
                    child: RangeBadge(flag: rangeFlag(m.value, indicator)),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _HintCard extends StatelessWidget {
  const _HintCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          const Icon(
            Icons.medical_services_outlined,
            size: 20,
            color: AppColors.link,
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, height: 19 / 13),
            ),
          ),
        ],
      ),
    );
  }
}
