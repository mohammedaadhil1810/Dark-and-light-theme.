import 'package:flutter/material.dart';

/// Every colour used in the app lives here. Change a colour once, and both
/// themes and all screens update.
class AppColors {
  AppColors._();

  // Light theme
  static const lightBackground = Color(0xFFFFFFFF);
  static const lightSurface = Color(0xFFF4F7F6);
  static const lightText = Color(0xFF1B1B1F);
  static const lightTextMuted = Color(0xFF5F6368);
  static const lightPrimary = Color(0xFF00695C);
  static const lightOnPrimary = Color(0xFFFFFFFF);

  // Dark theme
  static const darkBackground = Color(0xFF121414);
  static const darkSurface = Color(0xFF1E2221);
  static const darkText = Color(0xFFE6E9E8);
  static const darkTextMuted = Color(0xFFA8B0AE);
  static const darkPrimary = Color(0xFF4DB6AC);
  static const darkOnPrimary = Color(0xFF003733);
}
