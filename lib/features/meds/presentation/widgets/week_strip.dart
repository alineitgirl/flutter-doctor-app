import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';

/// Полоса недели Пн–Вс в шапке; выбранный день — белая плашка.
class WeekStrip extends StatelessWidget {
  const WeekStrip({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  /// Выбранный день (только дата).
  final DateTime selected;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final monday = selected.subtract(Duration(days: selected.weekday - 1));
    final weekdayFormat = DateFormat.E(locale);
    final fullFormat = DateFormat.MMMMEEEEd(locale);

    return Row(
      spacing: 6,
      children: [
        for (var i = 0; i < 7; i++)
          Expanded(
            child: _DayButton(
              key: Key('meds-day-$i'),
              weekday: _capitalize(
                weekdayFormat.format(monday.add(Duration(days: i))),
              ),
              dayOfMonth: monday.add(Duration(days: i)).day,
              semanticsLabel: fullFormat.format(monday.add(Duration(days: i))),
              selected: i == selected.weekday - 1,
              onTap: () => onSelected(monday.add(Duration(days: i))),
            ),
          ),
      ],
    );
  }
}

String _capitalize(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1).replaceAll('.', '');

class _DayButton extends StatelessWidget {
  const _DayButton({
    super.key,
    required this.weekday,
    required this.dayOfMonth,
    required this.semanticsLabel,
    required this.selected,
    required this.onTap,
  });

  final String weekday;
  final int dayOfMonth;
  final String semanticsLabel;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(19);
    final fg = selected ? AppColors.navy : Colors.white;

    return Semantics(
      button: true,
      selected: selected,
      label: semanticsLabel,
      excludeSemantics: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            constraints: const BoxConstraints(minHeight: 60),
            decoration: BoxDecoration(
              borderRadius: radius,
              color: selected
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.15),
              border: Border.all(
                color: selected
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.34),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 2,
              children: [
                Text(
                  weekday,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: fg,
                  ),
                ),
                Text(
                  '$dayOfMonth',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: fg,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
