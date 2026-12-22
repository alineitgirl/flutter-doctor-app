import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_tokens.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/gradient_header.dart';
import '../../../core/widgets/pill_badge.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/labs_calculator.dart';
import 'labs_providers.dart';
import 'widgets/lab_format.dart';
import 'widgets/sparkline.dart';

/// 06 · Анализы.
class LabsScreen extends ConsumerWidget {
  const LabsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(labsOverviewProvider);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.only(
          bottom: 16 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          GradientHeader(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    l10n.screenLabs,
                    style: const TextStyle(
                      fontSize: 26,
                      height: 32 / 26,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.26,
                    ),
                  ),
                ),
                Text(
                  l10n.labsSubtitle,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.onBrandMuted,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                const _ScanCard(),
                ...overview.when(
                  data: (o) => _content(context, o),
                  loading: () => const [
                    Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  ],
                  error: (e, _) => [
                    ErrorView(
                      error: e,
                      onRetry: () => ref.invalidate(labsControllerProvider),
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

  List<Widget> _content(BuildContext context, LabsOverview o) {
    final l10n = AppLocalizations.of(context);
    if (o.indicators.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Text(
            l10n.labsEmpty,
            textAlign: TextAlign.center,
            style: TextStyle(color: context.tokens.textSecondary),
          ),
        ),
      ];
    }

    final tiles = o.indicators;
    final report = o.latestReport;
    return [
      _SectionTitle(l10n.labsIndicators),
      for (var i = 0; i < tiles.length; i += 2)
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 10,
            children: [
              Expanded(child: _IndicatorTile(summary: tiles[i])),
              Expanded(
                child: i + 1 < tiles.length
                    ? _IndicatorTile(summary: tiles[i + 1])
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      if (report != null) ...[
        _SectionTitle(l10n.labsLatestReport),
        _ReportCard(summary: report),
      ],
    ];
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 2),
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

class _ScanCard extends StatelessWidget {
  const _ScanCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        gradient: tokens.brandGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyDeep.withValues(alpha: 0.32),
            blurRadius: 32,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Row(
        spacing: 14,
        children: [
          const _BlankIllustration(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Text(
                  l10n.labsScanPrompt,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 21 / 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                FilledButton.icon(
                  onPressed: () => context.go(AppRoutes.scan),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.navy,
                    minimumSize: const Size(0, 44),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  icon: const Icon(Icons.document_scanner_outlined, size: 18),
                  label: Text(l10n.labsScan),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Декоративный «бланк» из макета.
class _BlankIllustration extends StatelessWidget {
  const _BlankIllustration();

  @override
  Widget build(BuildContext context) {
    Widget line(Color color, {double widthFactor = 1, double height = 4}) =>
        FractionallySizedBox(
          widthFactor: widthFactor,
          alignment: Alignment.centerLeft,
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );

    const lineColor = AppColors.ringTrack;
    return ExcludeSemantics(
      child: Transform.rotate(
        angle: -0.1,
        child: Container(
          width: 64,
          height: 76,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.navyDeep.withValues(alpha: 0.35),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,
            children: [
              line(AppColors.link, widthFactor: 0.6, height: 5),
              line(lineColor),
              line(lineColor),
              line(lineColor, widthFactor: 0.7),
              line(AppColors.sky, widthFactor: 0.5),
            ],
          ),
        ),
      ),
    );
  }
}

class _IndicatorTile extends StatelessWidget {
  const _IndicatorTile({required this.summary});

  final IndicatorSummary summary;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final indicator = summary.indicator;
    final out = summary.flag != RangeFlag.normal;

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: BorderRadius.circular(tokens.cardRadius),
        onTap: () => context.go(AppRoutes.indicator(indicator.id)),
        child: GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(
                indicator.name,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: tokens.textSecondary,
                ),
              ),
              Text.rich(
                TextSpan(
                  text: formatLabValue(summary.latest.value, locale),
                  children: [
                    TextSpan(
                      text: ' ${indicator.unit}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: tokens.textSecondary,
                      ),
                    ),
                  ],
                ),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.22,
                ),
              ),
              Sparkline(
                values: summary.trend,
                color: out ? tokens.statusOverdue.foreground : AppColors.link,
              ),
              const Spacer(),
              RangeBadge(flag: summary.flag),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard({required this.summary});

  final ReportSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final out = summary.outOfRange;

    return GlassCard(
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 64),
        child: Row(
          spacing: 12,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: tokens.statusOk.background,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.description_outlined,
                size: 20,
                color: tokens.statusOk.foreground,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    summary.report.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    l10n.labsReportMeta(
                      shortLabDate(summary.report.takenAt, locale),
                      summary.total,
                    ),
                    style: TextStyle(fontSize: 13, color: tokens.textSecondary),
                  ),
                ],
              ),
            ),
            if (out > 0)
              PillBadge(
                icon: Icons.priority_high_rounded,
                text: l10n.labsOutOfRange(out),
                colors: tokens.statusOverdue,
              )
            else
              PillBadge(
                icon: Icons.check_rounded,
                text: l10n.labsAllNormal,
                colors: tokens.statusOk,
              ),
          ],
        ),
      ),
    );
  }
}
