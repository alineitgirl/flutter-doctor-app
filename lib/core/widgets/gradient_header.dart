import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_tokens.dart';

/// Шапка экрана с фирменным градиентом и скруглённым низом.
class GradientHeader extends StatelessWidget {
  const GradientHeader({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;

    return GradientBackground(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, topInset + 20, 20, 26),
        child: OnBrand(child: child),
      ),
    );
  }
}

/// Фон шапки (градиент, скругление, тень) без содержимого и отступов.
///
/// Нужен, когда содержимое кладётся поверх отдельно — например, на Главной,
/// где на шапку заходит карточка.
class GradientBackground extends StatelessWidget {
  const GradientBackground({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: tokens.brandGradient,
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(tokens.headerRadius),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.navyDeep.withValues(alpha: 0.28),
              blurRadius: 40,
              offset: const Offset(0, 18),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

/// Белый текст и иконки для содержимого на градиенте.
class OnBrand extends StatelessWidget {
  const OnBrand({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DefaultTextStyle.merge(
      style: const TextStyle(color: Colors.white),
      child: IconTheme.merge(
        data: const IconThemeData(color: Colors.white),
        child: child,
      ),
    );
  }
}
