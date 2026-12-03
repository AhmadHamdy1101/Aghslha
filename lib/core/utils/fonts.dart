import 'package:flutter/material.dart';
import 'colors.dart';

class AppFonts {
  // Inter (LTR / English & Numbers)
  static const String inter = 'Inter';

  // Cairo (RTL / Arabic)
  static const String cairo = 'Cairo';

  // Typography Scale
  static const TextStyle displayMobile = TextStyle(
    fontFamily: inter,
    fontSize: 28,
    fontWeight: FontWeight.bold,
    height: 34 / 28,
    color: AppColors.darkText,
  );

  static const TextStyle headlineLarge = TextStyle(
    fontFamily: inter,
    fontSize: 24,
    fontWeight: FontWeight.bold,
    height: 30 / 24,
    color: AppColors.darkText,
  );

  static const TextStyle titleLarge = TextStyle(
    fontFamily: inter,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
    color: AppColors.darkText,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: inter,
    fontSize: 14,
    fontWeight: FontWeight.normal,
    height: 20 / 14,
    color: AppColors.darkText,
  );

  static const TextStyle captionSemiBold = TextStyle(
    fontFamily: inter,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    color: AppColors.darkText,
  );

  // Arabic Typography (Cairo)
  static const TextStyle cairoBold22 = TextStyle(
    fontFamily: cairo,
    fontSize: 22,
    fontWeight: FontWeight.bold,
    height: 32 / 22,
    color: AppColors.darkText,
  );

  static const TextStyle cairoBold16 = TextStyle(
    fontFamily: cairo,
    fontSize: 16,
    fontWeight: FontWeight.bold,
    height: 24 / 16,
    color: AppColors.darkText,
  );

  static const TextStyle cairoMedium14 = TextStyle(
    fontFamily: cairo,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 22 / 14,
    color: AppColors.darkText,
  );

  static const TextStyle cairoSemiBold12 = TextStyle(
    fontFamily: cairo,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 18 / 12,
    color: AppColors.primaryBlue,
  );
}
