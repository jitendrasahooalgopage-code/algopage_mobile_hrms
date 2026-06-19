import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const companyTitle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const companySubTitle = TextStyle(
    fontSize: 12,
    letterSpacing: 4,
    color: AppColors.textSecondary,
  );

  static const tagline = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.secondary,
  );

  static const loading = TextStyle(
    fontSize: 13,
    color: AppColors.textSecondary,
  );

  static const poweredBy = TextStyle(
    fontSize: 12,
    color: AppColors.textSecondary,
  );

  static const appName = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );
}