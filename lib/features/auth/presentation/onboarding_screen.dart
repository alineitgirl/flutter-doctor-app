import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_tokens.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/auth_layout.dart';

/// 01 · Приветствие.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: BrandBackdrop(
        child: Column(
          children: [
            const Expanded(child: _Illustration()),
            AuthSheet(
              padding: EdgeInsets.fromLTRB(24, 26, 24, 20 + bottomInset),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _PageDots(),
                  const SizedBox(height: 14),
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.onboardingTitle,
                      style: const TextStyle(
                        fontSize: 30,
                        height: 36 / 30,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.onboardingBody,
                    style: TextStyle(
                      fontSize: 16,
                      height: 24 / 16,
                      color: context.tokens.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  GradientButton(
                    label: l10n.onboardingStart,
                    onPressed: () => context.go(AppRoutes.signUp),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    style: TextButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onPressed: () => context.go(AppRoutes.login),
                    child: Text(l10n.onboardingHaveAccount),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots();

  @override
  Widget build(BuildContext context) {
    Widget dot({required bool active}) => Container(
      width: active ? 28 : 6,
      height: 6,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(3),
        color: active ? null : AppColors.dotInactive,
        gradient: active
            ? const LinearGradient(colors: [AppColors.navy, AppColors.blue])
            : null,
      ),
    );

    return ExcludeSemantics(
      child: Row(
        spacing: 6,
        children: [dot(active: true), dot(active: false), dot(active: false)],
      ),
    );
  }
}

/// Кольца, линия пульса и «парящие» карточки. Декоративно: скрыто от
/// screen reader, анимация отключается при reduce-motion.
class _Illustration extends StatefulWidget {
  const _Illustration();

  @override
  State<_Illustration> createState() => _IllustrationState();
}

class _IllustrationState extends State<_Illustration>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;

    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final h = constraints.maxHeight;

          Widget floating(double phase, Widget child) => AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final t = math.sin((_controller.value + phase) * 2 * math.pi);
              return Transform.translate(
                offset: Offset(0, -4.5 * (1 + t)),
                child: child,
              );
            },
            child: child,
          );

          return Stack(
            clipBehavior: Clip.none,
            children: [
              const Positioned.fill(
                child: CustomPaint(painter: _RingsPainter()),
              ),
              Positioned(
                left: 22,
                top: h * 0.14,
                child: floating(
                  0,
                  _FloatingCard(
                    icon: Icons.water_drop_outlined,
                    colors: tokens.statusOk,
                    title: l10n.onboardingCardBlood,
                    subtitle: l10n.onboardingCardBloodStatus,
                    subtitleColor: tokens.statusOk.foreground,
                  ),
                ),
              ),
              Positioned(
                right: 20,
                top: h * 0.43,
                child: floating(
                  0.33,
                  _FloatingCard(
                    icon: Icons.medication_outlined,
                    colors: const StatusColors(
                      background: AppColors.linkSoft,
                      foreground: AppColors.link,
                    ),
                    title: l10n.onboardingCardD3,
                    subtitle: l10n.onboardingCardD3Time,
                    subtitleColor: tokens.textSecondary,
                  ),
                ),
              ),
              Positioned(
                left: 32,
                top: h * 0.68,
                child: floating(
                  0.66,
                  _FloatingCard(
                    icon: Icons.schedule_rounded,
                    colors: tokens.statusSoon,
                    title: l10n.onboardingCardDentist,
                    subtitle: l10n.onboardingCardDentistStatus,
                    subtitleColor: tokens.statusSoon.foreground,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FloatingCard extends StatelessWidget {
  const _FloatingCard({
    required this.icon,
    required this.colors,
    required this.title,
    required this.subtitle,
    required this.subtitleColor,
  });

  final IconData icon;
  final StatusColors colors;
  final String title;
  final String subtitle;
  final Color subtitleColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 16, 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: 0.96),
            Colors.white.withValues(alpha: 0.84),
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.95)),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyDeep.withValues(alpha: 0.36),
            blurRadius: 36,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 10,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: colors.background,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, size: 20, color: colors.foreground),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: subtitleColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RingsPainter extends CustomPainter {
  const _RingsPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.46);
    final scale = math.min(size.width / 390, size.height / 470);

    canvas.drawCircle(
      center,
      230 * scale,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.sky.withValues(alpha: 0.6),
            AppColors.sky.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: 230 * scale)),
    );
    canvas.drawCircle(
      center,
      150 * scale,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = Colors.white.withValues(alpha: 0.16),
    );
    canvas.drawCircle(
      center,
      110 * scale,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = AppColors.gold.withValues(alpha: 0.75),
    );
    canvas.drawCircle(
      center,
      76 * scale,
      Paint()..color = Colors.white.withValues(alpha: 0.16),
    );

    // Линия пульса, как на макете (координаты относительно центра колец).
    Offset p(double x, double y) =>
        center + Offset((x - 195) * scale, (y - 230) * scale);
    final pulse = Path()
      ..moveTo(p(140, 236).dx, p(140, 236).dy)
      ..lineTo(p(166, 236).dx, p(166, 236).dy)
      ..lineTo(p(179, 202).dx, p(179, 202).dy)
      ..lineTo(p(201, 272).dx, p(201, 272).dy)
      ..lineTo(p(217, 236).dx, p(217, 236).dy)
      ..lineTo(p(255, 236).dx, p(255, 236).dy);
    canvas.drawPath(
      pulse,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6 * scale
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(_RingsPainter oldDelegate) => false;
}
