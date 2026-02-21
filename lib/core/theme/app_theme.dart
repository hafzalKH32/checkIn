// lib/theme/blue_theme.dart
import 'dart:ui';

import 'package:flutter/material.dart';

class BlueTheme {
  // Light theme colors
  static const Color primaryBlue = Color(0xFF2A6BFF);
  static const Color secondaryBlue = Color(0xFF4A90E2);
  static const Color lightBlue = Color(0xFF6AB0FF);
  static const Color darkBlue = Color(0xFF1A4B99);
  static const Color navyBlue = Color(0xFF0A2472);
  static const Color backgroundBlue = Color(0xFFF0F8FF);
  static const Color cardBlue = Color(0xFFE6F0FF);

  // Dark theme colors
  static const Color darkPrimaryBlue = Color(0xFF4A90E2);
  static const Color darkSecondaryBlue = Color(0xFF2A6BFF);
  static const Color darkLightBlue = Color(0xFF1A4B99);
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkCard = Color(0xFF2C2C2C);
  static const Color darkText = Color(0xFFE0E0E0);
  static const Color darkSubtext = Color(0xFFA0A0A0);

  // Get colors based on theme mode
  static Color getPrimaryColor(bool isDarkMode) =>
      isDarkMode ? darkPrimaryBlue : primaryBlue;

  static Color getSecondaryColor(bool isDarkMode) =>
      isDarkMode ? darkSecondaryBlue : secondaryBlue;

  static Color getBackgroundColor(bool isDarkMode) =>
      isDarkMode ? darkBackground : backgroundBlue;

  static Color getSurfaceColor(bool isDarkMode) =>
      isDarkMode ? darkSurface : Colors.white;

  static Color getCardColor(bool isDarkMode) =>
      isDarkMode ? darkCard : cardBlue;

  static Color getTextColor(bool isDarkMode) =>
      isDarkMode ? darkText : darkBlue;

  static Color getSubtextColor(bool isDarkMode) =>
      isDarkMode ? darkSubtext : Colors.grey.shade600;
}