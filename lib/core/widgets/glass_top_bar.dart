import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';

/// Верхняя панель вложенных экранов из макетов: стеклянная круглая кнопка
/// «Назад», заголовок и необязательное действие справа.
class GlassTopBar extends StatelessWidget {
  const GlassTopBar({
    super.key,
    required this.title,
    required this.fallbackLocation,
    this.action,
  });

  final String title;

  /// Куда вернуться, если в стеке навигации нечего закрывать.
  final String fallbackLocation;

  /// Например, [GlassIconButton] «Добавить значение».
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        spacing: 10,
        children: [
          GlassIconButton(
            icon: Icons.chevron_left_rounded,
            label: l10n.commonBack,
            onPressed: () =>
                context.canPop() ? context.pop() : context.go(fallbackLocation),
          ),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}

/// Круглая «стеклянная» кнопка-иконка 46×46 с подписью для диктора.
class GlassIconButton extends StatelessWidget {
  const GlassIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onPressed,
            child: Ink(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.78),
                border: Border.all(color: Colors.white.withValues(alpha: 0.92)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow.withValues(alpha: 0.11),
                    blurRadius: 34,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: Icon(icon, size: 26, color: AppColors.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}
