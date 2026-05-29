import 'package:flutter/material.dart';

class AppColors {
  // Brand Base Colors
  static const Color background = Color(0xFFF9FAFB);
  static const Color cardBg = Colors.white;

  // Role/Section Accent Colors
  static const Color memberBlue = Color(0xFF00A3FF);
  static const Color memberOrange = Color(0xFFFF6D3B);
  static const Color greenAccent = Color(0xFF20C997);
  static const Color darkBlue = Color(0xFF0A111F);

  // Borders and Shading
  static const Color cardBorderBlue = Color(0xFFB9E5FF);
  static const Color exerciseBg = Color(0xFFFFF2EE);
  static const Color statsCardBg = Color(0xFFF4F6F8);
  static const Color basicBadgeBg = Color(0xFFE2E2D5);

  // Text Colors
  static const Color textDark = Color(0xFF1C1C1E);
  static const Color textSecondary = Color(0xff869382);
  static const Color textLight = Colors.white;
  static const Color textMuted = Color(0xFF9EABB4);

static const Color darkBg = Color(0xFF343A40);

  // Gradient definitions
  static const Gradient referralGradient = LinearGradient(
    colors: [
      Color(0xFF3B5B72),
      Color(0xFF1E3545),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient stellarCashCardGradient = LinearGradient(
    colors: [
      Color(0xFFE8F6FF),
      Color(0xFFFFF5F1),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
