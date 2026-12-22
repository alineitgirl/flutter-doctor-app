import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_tokens.dart';

/// Фон экранов приветствия и входа: фирменный градиент и мягкие пятна.
class BrandBackdrop extends StatelessWidget {
  const BrandBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: DecoratedBox(
        decoration: BoxDecoration(gradient: context.tokens.brandGradient),
        child: Stack(
          children: [
            const Positioned(
              right: -70,
              top: -70,
              child: _Blob(size: 270, color: AppColors.sky, opacity: 0.6),
            ),
            const Positioned(
              left: -60,
              top: 200,
              child: _Blob(size: 220, color: AppColors.violet, opacity: 0.42),
            ),
            Positioned.fill(child: child),
          ],
        ),
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.size, required this.color, required this.opacity});

  final double size;
  final Color color;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            center: const Alignment(-0.3, -0.3),
            colors: [
              color.withValues(alpha: opacity),
              color.withValues(alpha: 0),
            ],
            stops: const [0, 0.7],
          ),
        ),
      ),
    );
  }
}

/// Белый лист снизу экрана со скруглёнными верхними углами.
class AuthSheet extends StatelessWidget {
  const AuthSheet({super.key, required this.child, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.97),
            Colors.white.withValues(alpha: 0.93),
          ],
        ),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(38)),
        border: const Border(top: BorderSide(color: Colors.white)),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyDeep.withValues(alpha: 0.3),
            blurRadius: 44,
            offset: const Offset(0, -18),
          ),
        ],
      ),
      child: DefaultTextStyle.merge(
        style: const TextStyle(color: AppColors.textPrimary),
        child: child,
      ),
    );
  }
}
