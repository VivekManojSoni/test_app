import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF1E3A8A); // Deep corporate blue
  static const Color primaryLight = Color(0xFF3B82F6); // Lighter blue
  static const Color secondary = Color(0xFF10B981); // Emerald green

  static const Color success = Color(0xFF10B981); // Emerald 500
  static const Color error = Color(0xFFEF4444); // Red 500
  static const Color warning = Color(0xFFF59E0B); // Amber 500
  static const Color info = Color(0xFF3B82F6); // Blue 500

  static const Color backgroundLight = Color(0xFFF9FAFB); // Gray 50
  static const Color surfaceLight = Color(0xFFFFFFFF); // White

  static const Color backgroundDark = Color(0xFF111827); // Gray 900
  static const Color surfaceDark = Color(0xFF1F2937); // Gray 800

  static const Color grey50 = Color(0xFFF9FAFB);
  static const Color grey100 = Color(0xFFF3F4F6);
  static const Color grey200 = Color(0xFFE5E7EB);
  static const Color grey300 = Color(0xFFD1D5DB);
  static const Color grey400 = Color(0xFF9CA3AF);
  static const Color grey500 = Color(0xFF6B7280);
  static const Color grey600 = Color(0xFF4B5563);
  static const Color grey700 = Color(0xFF374151);
  static const Color grey800 = Color(0xFF1F2937);
  static const Color grey900 = Color(0xFF111827);

  // Borders
  static const Color borderLight = Color(0xFFE5E7EB); // Gray 200
  static const Color borderDark = Color(0xFF374151); // Gray 700

  // Text Colors
  static const Color textPrimaryLight = Color(0xFF111827); // Gray 900
  static const Color textSecondaryLight = Color(0xFF4B5563); // Gray 600
  static const Color textInverse = Color(0xFFFFFFFF); // White text

  static const Color textPrimaryDark = Color(0xFFF9FAFB); // Gray 50
  static const Color textSecondaryDark = Color(0xFF9CA3AF); // Gray 400
  static const Color textTertiary = Color(0xFF9CA3AF);
  // Aliases
  static const Color textPrimary = textPrimaryLight;
  static const Color textSecondary = textSecondaryLight;

  /// Returns a standardized color based on status string
  static Color getStatusColor(String status) {
    final s = status.toLowerCase();
    if (s.contains('present') ||
        s.contains('active') ||
        s.contains('approved') ||
        s.contains('completed')) {
      return success;
    }
    if (s.contains('absent') ||
        s.contains('rejected') ||
        s.contains('failed')) {
      return error;
    }
    if (s.contains('late') || s.contains('progress') || s.contains('pending')) {
      return warning;
    }
    if (s.contains('leave') || s.contains('info')) {
      return info;
    }
    return grey500;
  }
}
