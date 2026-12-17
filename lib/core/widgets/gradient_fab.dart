import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_colors.dart';

/// Квадратная градиентная кнопка «+» из макетов (62×62, радиус 22).
///
/// Внутри `AppShell` передавайте [bottomInset] = [GradientFab.navInset] от
/// контекста экрана: стандартное размещение FAB во вложенном `Scaffold`
/// не учитывает высоту плавающей навигации.
class GradientFab extends StatelessWidget {
  const GradientFab({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = Icons.add_rounded,
    this.bottomInset = 0,
  });

  /// Высота плавающей навигации над системным отступом.
  ///
  /// В `AppShell` (`extendBody`) она приходит экрану в
  /// `MediaQuery.padding.bottom`; системный отступ Scaffold учтёт сам.
  static double navInset(BuildContext context) {
    final media = MediaQuery.of(context);
    final inset = media.padding.bottom - media.viewPadding.bottom;
    return inset > 0 ? inset : 0;
  }

  /// Подпись для подсказки и экранного диктора.
  final String label;
  final VoidCallback onPressed;
  final IconData icon;

  /// Дополнительный отступ снизу (см. [navInset]).
  final double bottomInset;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(22);
    final button = Tooltip(
      message: label,
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onPressed,
            borderRadius: radius,
            child: Ink(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                borderRadius: radius,
                gradient: const LinearGradient(
                  colors: [AppColors.navy, AppColors.blue],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.link.withValues(alpha: 0.48),
                    blurRadius: 32,
                    offset: const Offset(0, 16),
                  ),
                ],
              ),
              child: Icon(icon, size: 30, color: Colors.white),
            ),
          ),
        ),
      ),
    );

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: button,
    );
  }
}
