import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/widgets/pill_badge.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/lab_indicator.dart';
import '../../domain/labs_calculator.dart';

/// «5,1», «128», «4,85» — по правилам локали, не больше двух знаков.
String formatLabValue(double value, String locale) =>
    (NumberFormat.decimalPattern(
      locale,
    )..maximumFractionDigits = 2).format(value);

/// «12 дек» без точки сокращения, как на макетах.
String shortLabDate(DateTime date, String locale) =>
    DateFormat.MMMd(locale).format(date.toLocal()).replaceAll('.', '');

/// «норма 30–150», «норма до 5,2»; `null`, если нормы нет.
String? refRangeText(
  AppLocalizations l10n,
  LabIndicator indicator,
  String locale,
) {
  final low = indicator.refLow, high = indicator.refHigh;
  String f(double v) => formatLabValue(v, locale);
  return switch ((low, high)) {
    (final l?, final h?) => l10n.rangeBoth(f(l), f(h)),
    (null, final h?) => l10n.rangeUpTo(f(h)),
    (final l?, null) => l10n.rangeFrom(f(l)),
    _ => null,
  };
}

extension RangeFlagStyle on RangeFlag {
  String label(AppLocalizations l10n) => switch (this) {
    RangeFlag.normal => l10n.rangeNormal,
    RangeFlag.low => l10n.rangeLow,
    RangeFlag.high => l10n.rangeHigh,
  };

  /// Направление отклонения видно и без цвета.
  IconData get icon => switch (this) {
    RangeFlag.normal => Icons.check_rounded,
    RangeFlag.low => Icons.arrow_downward_rounded,
    RangeFlag.high => Icons.arrow_upward_rounded,
  };

  StatusColors colors(AppTokens tokens) =>
      this == RangeFlag.normal ? tokens.statusOk : tokens.statusOverdue;
}

/// Бейдж «В порядке» / «Ниже нормы» / «Выше нормы».
class RangeBadge extends StatelessWidget {
  const RangeBadge({super.key, required this.flag, this.onBrand = false});

  final RangeFlag flag;

  /// На градиенте: белая подложка, цветной текст.
  final bool onBrand;

  @override
  Widget build(BuildContext context) {
    final colors = flag.colors(context.tokens);
    return PillBadge(
      icon: flag.icon,
      text: flag.label(AppLocalizations.of(context)),
      colors: onBrand
          ? StatusColors(
              background: Colors.white,
              foreground: colors.foreground,
            )
          : colors,
    );
  }
}
