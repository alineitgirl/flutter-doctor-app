import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_tokens.dart';

/// Бейдж-«пилюля»: иконка + текст на цветной подложке.
/// Статус передаётся не только цветом, но и иконкой с текстом.
class PillBadge extends StatelessWidget {
  const PillBadge({
    super.key,
    required this.icon,
    required this.text,
    required this.colors,
  });

  final IconData icon;
  final String text;
  final StatusColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Icon(icon, size: 13, color: colors.foreground),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: colors.foreground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
