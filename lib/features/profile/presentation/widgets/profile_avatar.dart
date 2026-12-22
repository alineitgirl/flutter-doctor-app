import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';

/// Круглый аватар с первой буквой имени в золотой рамке (макеты 03 и 13).
/// Пока профиль загружается, вместо буквы показывается иконка.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.initial,
    this.radius = 22,
    this.fontSize = 18,
  });

  final String? initial;
  final double radius;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final letter = initial;

    return ExcludeSemantics(
      child: Container(
        padding: EdgeInsets.all(radius > 30 ? 3 : 2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.goldLight, AppColors.gold],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.navyDeep.withValues(alpha: 0.35),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: CircleAvatar(
          radius: radius,
          backgroundColor: AppColors.navy,
          child: letter == null
              ? Icon(
                  Icons.person_outline_rounded,
                  color: Colors.white,
                  size: radius,
                )
              : Text(
                  letter,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: fontSize,
                    fontWeight: FontWeight.w800,
                  ),
                ),
        ),
      ),
    );
  }
}
