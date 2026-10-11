import 'package:chamalo_app/app/theme/app_colors.dart';
import 'package:chamalo_app/app/theme/app_radius.dart';
import 'package:chamalo_app/app/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

abstract final class AppTheme {
  static ThemeData get dark {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.rubyPrimary,
          brightness: Brightness.dark,
        ).copyWith(
          primary: AppColors.rubyPrimary,
          secondary: AppColors.orangeGlow,
          surface: AppColors.charcoal,
          onPrimary: AppColors.offWhite,
          onSecondary: AppColors.black,
          onSurface: AppColors.offWhite,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.black,
      textTheme: AppTextStyles.textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.black,
        foregroundColor: AppColors.offWhite,
        centerTitle: false,
        elevation: 0,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.rubyPrimary,
          foregroundColor: AppColors.offWhite,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.fieldFill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.fieldStroke),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.fieldStroke),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(color: AppColors.orangeGlow, width: 1.4),
        ),
        labelStyle: const TextStyle(color: AppColors.subtleText),
        hintStyle: const TextStyle(color: AppColors.subtleText),
      ),
    );
  }
}
