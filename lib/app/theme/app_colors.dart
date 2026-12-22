import 'package:material_ui/material_ui.dart';

/// Палитра из макетов (claude.ai Design canvas, экран 03 · Главная).
abstract final class AppColors {
  static const background = Color(0xFFE9EFFB);
  static const textPrimary = Color(0xFF0B1736);
  static const textSecondary = Color(0xFF46577A);
  static const link = Color(0xFF1F5FBF);

  /// Светлая подложка под ссылочные бейджи («2 файла»).
  static const linkSoft = Color(0xFFE4EDFE);

  /// Линии сетки графиков.
  static const chartGrid = Color(0xFFD9E3F5);

  /// Пунктирная рамка кнопки «Прикрепить».
  static const attachBorder = Color(0xFF6F8FCB);

  /// Линия ленты в журнале визитов.
  static const timeline = Color(0xFF8FB0EA);

  static const navyDeep = Color(0xFF051642);
  static const navy = Color(0xFF123A96);
  static const blue = Color(0xFF2F6BDA);
  static const sky = Color(0xFF5EC8F2);
  static const violet = Color(0xFF8B7CFF);
  static const goldLight = Color(0xFFF3E2B3);
  static const gold = Color(0xFFC9A45C);
  static const ringTrack = Color(0xFFDCE6F8);

  /// Рамка полей ввода на белом листе (экраны входа).
  static const fieldBorder = Color(0xFF8093B8);

  /// Неактивные точки индикатора страниц.
  static const dotInactive = Color(0xFFB9C8E4);

  /// Вторичный текст на градиентной шапке.
  static const onBrandMuted = Color(0xFFDCE8FF);

  /// Цвет мягких синих теней у карточек и навигации.
  static const shadow = Color(0xFF0B2369);

  static const okBackground = Color(0xFFDDF3E6);
  static const okForeground = Color(0xFF0F6A3D);
  static const soonBackground = Color(0xFFFFEFCB);
  static const soonForeground = Color(0xFF7A4D00);
  static const overdueBackground = Color(0xFFFDE4E2);
  static const overdueForeground = Color(0xFFB3261E);
}
