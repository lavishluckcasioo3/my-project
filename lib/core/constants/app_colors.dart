import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primaryDark = Color(0xFF1A1A2E);
  static const Color primaryMedium = Color(0xFF16213E);
  static const Color primaryLight = Color(0xFF0F3460);
  static const Color accent = Color(0xFF00D9FF);
  static const Color accentGreen = Color(0xFF00E676);
  static const Color accentOrange = Color(0xFFFF9800);
  static const Color accentRed = Color(0xFFFF5252);

  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF0D0D1A);
  static const Color darkSurface = Color(0xFF1A1A2E);
  static const Color darkCard = Color(0xFF222240);
  static const Color darkCardBorder = Color(0xFF2A2A4A);

  // Light Theme Colors
  static const Color lightBackground = Color(0xFFF5F7FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightCardBorder = Color(0xFFE0E6ED);

  // Text Colors
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textLight = Color(0xFFB0B0C0);
  static const Color textGrey = Color(0xFF8E8EA0);
  static const Color textDark = Color(0xFF1A1A2E);
  static const Color textDarkSecondary = Color(0xFF5A5A7A);

  // Status Colors
  static const Color online = Color(0xFF00E676);
  static const Color offline = Color(0xFFFF5252);
  static const Color blocked = Color(0xFFFF9800);
  static const Color warning = Color(0xFFFFD600);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF00D9FF), Color(0xFF0F3460)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1A1A2E), Color(0xFF222240)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF00D9FF), Color(0xFF00E676)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Router Brand Colors
  static const Color huaweiRed = Color(0xFFCE0E2D);
  static const Color tplinkGreen = Color(0xFF4DB848);
  static const Color fiberhomeBlue = Color(0xFF0066CC);
  static const Color tendaBlue = Color(0xFF0099FF);
  static const Color zteBlue = Color(0xFF004B8D);
  static const Color ptclGreen = Color(0xFF00A651);
}
