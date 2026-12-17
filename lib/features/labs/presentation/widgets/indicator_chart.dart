import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/lab_indicator.dart';
import '../../domain/lab_measurement.dart';
import '../../domain/labs_calculator.dart';
import 'lab_format.dart';

/// График динамики показателя с полосой нормы и отметкой отклонений.
class IndicatorChart extends StatelessWidget {
  const IndicatorChart({
    super.key,
    required this.indicator,
    required this.series,
  });

  final LabIndicator indicator;

  /// Значения за выбранный период, по возрастанию даты; не пустой.
  final List<LabMeasurement> series;

  static const _day = Duration(days: 1);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    final first = series.first.takenAt;
    double x(DateTime d) => d.difference(first).inHours / 24;
    final span = x(series.last.takenAt);
    final values = [for (final m in series) m.value];
    final scale = chartScale(values, indicator);
    final refLow = indicator.refLow, refHigh = indicator.refHigh;
    final hasBand = refLow != null || refHigh != null;
    final secondary = TextStyle(fontSize: 12, color: tokens.textSecondary);

    final spots = [for (final m in series) FlSpot(x(m.takenAt), m.value)];
    final lastFlag = rangeFlag(series.last.value, indicator);

    final semantics = [
      l10n.indicatorChartLabel(
        indicator.name,
        formatLabValue(values.first, locale),
        formatLabValue(values.last, locale),
        indicator.unit,
      ),
      ?refRangeText(l10n, indicator, locale),
    ].join(', ');

    final chart = LineChart(
      duration: reduceMotion
          ? Duration.zero
          : const Duration(milliseconds: 250),
      LineChartData(
        // Одна точка — даём графику ширину, чтобы она встала по центру.
        minX: span == 0 ? -1 : 0,
        maxX: span == 0 ? 1 : span,
        minY: 0,
        maxY: scale.max,
        clipData: const FlClipData.all(),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: scale.step,
          getDrawingHorizontalLine: (_) =>
              const FlLine(color: AppColors.chartGrid, strokeWidth: 1),
        ),
        rangeAnnotations: RangeAnnotations(
          horizontalRangeAnnotations: [
            if (hasBand)
              HorizontalRangeAnnotation(
                y1: refLow ?? 0,
                y2: math.min(refHigh ?? scale.max, scale.max),
                color: tokens.statusOk.background,
              ),
          ],
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 34,
              interval: scale.step,
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                child: Text(formatLabValue(value, locale), style: secondary),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: span > 0,
              reservedSize: 24,
              interval: math.max(span / 4, 1),
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  DateFormat.MMM(locale)
                      .format(first.add(_day * value).toLocal())
                      .replaceAll('.', ''),
                  style: secondary,
                ),
              ),
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => AppColors.textPrimary,
            getTooltipItems: (spots) => [
              for (final s in spots)
                LineTooltipItem(
                  '${formatLabValue(s.y, locale)} ${indicator.unit}\n'
                  '${shortLabDate(series[s.spotIndex].takenAt, locale)}',
                  const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            barWidth: 3,
            isStrokeCapRound: true,
            gradient: const LinearGradient(
              colors: [AppColors.navy, AppColors.blue],
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.blue.withValues(alpha: 0.3),
                  AppColors.blue.withValues(alpha: 0),
                ],
              ),
            ),
            dotData: FlDotData(
              getDotPainter: (spot, _, _, index) {
                final isLast = index == spots.length - 1;
                final out = rangeFlag(spot.y, indicator) != RangeFlag.normal;
                if (isLast) {
                  return FlDotCirclePainter(
                    radius: 6,
                    color: lastFlag == RangeFlag.normal
                        ? AppColors.link
                        : tokens.statusOverdue.foreground,
                    strokeWidth: 2.5,
                    strokeColor: Colors.white,
                  );
                }
                return FlDotCirclePainter(
                  radius: 4,
                  color: Colors.white,
                  strokeWidth: 2.5,
                  strokeColor: out
                      ? tokens.statusOverdue.foreground
                      : AppColors.link,
                );
              },
            ),
          ),
        ],
      ),
    );

    final band = refRangeText(l10n, indicator, locale);
    return Semantics(
      label: semantics,
      image: true,
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            SizedBox(height: 210, child: chart),
            if (band != null)
              Row(
                spacing: 6,
                children: [
                  Container(
                    width: 14,
                    height: 10,
                    decoration: BoxDecoration(
                      color: tokens.statusOk.background,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  Text(
                    band,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: tokens.statusOk.foreground,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
