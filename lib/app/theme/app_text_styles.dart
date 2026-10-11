import 'package:chamalo_app/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

abstract final class AppTextStyles {
  static const textTheme = TextTheme(
    displaySmall: TextStyle(
      color: AppColors.offWhite,
      fontSize: 38,
      fontWeight: FontWeight.w800,
      height: 1.05,
      letterSpacing: 0,
    ),
    headlineSmall: TextStyle(
      color: AppColors.offWhite,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 1.15,
      letterSpacing: 0,
    ),
    titleLarge: TextStyle(
      color: AppColors.offWhite,
      fontSize: 20,
      fontWeight: FontWeight.w700,
      height: 1.2,
      letterSpacing: 0,
    ),
    titleMedium: TextStyle(
      color: AppColors.offWhite,
      fontSize: 16,
      fontWeight: FontWeight.w700,
      height: 1.25,
      letterSpacing: 0,
    ),
    bodyLarge: TextStyle(
      color: AppColors.offWhite,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      height: 1.45,
      letterSpacing: 0,
    ),
    bodyMedium: TextStyle(
      color: AppColors.mutedText,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      height: 1.45,
      letterSpacing: 0,
    ),
    labelLarge: TextStyle(
      color: AppColors.offWhite,
      fontSize: 14,
      fontWeight: FontWeight.w700,
      height: 1.2,
      letterSpacing: 0,
    ),
    labelMedium: TextStyle(
      color: AppColors.mutedText,
      fontSize: 12,
      fontWeight: FontWeight.w700,
      height: 1.2,
      letterSpacing: 0,
    ),
  );
}
