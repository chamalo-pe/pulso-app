import 'package:chamalo_app/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

abstract final class AppGradients {
  static const introBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0, 0.28, 0.58, 0.82, 1],
    colors: [
      AppColors.rubyDark,
      AppColors.redAccent,
      AppColors.orangeGlow,
      AppColors.inkBlack,
      AppColors.inkBlack,
    ],
  );

  static const primaryCta = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [AppColors.rubyPrimary, AppColors.redAccent, AppColors.orangeGlow],
  );
}
