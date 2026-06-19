import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF123B8F);

  static const Color secondary = Color(0xFF3A9D9A);

  static const Color background = Color(0xFFF5F6F8);

  static const Color cardBackground = Colors.white;

  static const Color textPrimary = Color(0xFF123B8F);

  static const Color textSecondary = Color(0xFF707070);

  static const Color divider = Color(0xFFD9D9D9);

  static const Color progressBackground = Color(0xFFE8E8E8);

  static final Color navShadow = primary.withOpacity(0.06);

  // Semantic Feedback Colors for Snackbars
  static const Color success = Color(0xFF10B981); // Premium Emerald Green
  static const Color warning = Color(0xFFF59E0B); // Warm Amber
  static const Color error = Color(0xFFEF4444);   // Crisp Rose Red
  static const Color info = Color(0xFF3B82F6);    // Clear Blue
}