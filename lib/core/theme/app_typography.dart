import 'package:flutter/material.dart';
import 'package:test_app/core/constants/app_colors.dart';
import 'package:test_app/core/utils/responsive_helper.dart';

class AppTypography {
  static const String fontFamily = 'Manrope';
  static const String poppinsFontFamily = 'Poppins';

  // Base Styles (Non-responsive, used for Theme or default values)
  static const TextStyle displayLargeBase = TextStyle(
    fontFamily: fontFamily,
    fontSize: 48,
    fontWeight: FontWeight.w700,
    height: 0.833,
    color: AppColors.textPrimaryLight,
    letterSpacing: 0,
  );

  static const TextStyle headlineLargeBase = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle headlineMediumBase = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle titleLargeBase = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle titleMediumBase = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle bodyLargeBase = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle bodyMediumBase = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle bodySmallBase = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle labelMediumBase = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle authHeaderBase = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle authLabelBase = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimaryLight,
  );

  static const TextStyle preferenceLabelBase = TextStyle(
    fontFamily: poppinsFontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimaryLight,
    height: 20 / 18,
  );

  static const TextStyle preferenceTitleBase = TextStyle(
    fontFamily: poppinsFontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimaryLight,
    height: 27 / 24,
  );

  static const TextStyle poppinsBase = TextStyle(
    fontFamily: poppinsFontFamily,
    color: AppColors.textPrimaryLight,
  );
}

extension TypographyExtension on BuildContext {
  TextStyle get displayLarge => AppTypography.displayLargeBase.copyWith(fontSize: rsp(48));
  TextStyle get headlineLarge => AppTypography.headlineLargeBase.copyWith(fontSize: rsp(32));
  TextStyle get headlineMedium => AppTypography.headlineMediumBase.copyWith(fontSize: rsp(24));
  TextStyle get titleLarge => AppTypography.titleLargeBase.copyWith(fontSize: rsp(20));
  TextStyle get titleMedium => AppTypography.titleMediumBase.copyWith(fontSize: rsp(18));
  TextStyle get bodyLarge => AppTypography.bodyLargeBase.copyWith(fontSize: rsp(16));
  TextStyle get bodyMedium => AppTypography.bodyMediumBase.copyWith(fontSize: rsp(14));
  TextStyle get bodySmall => AppTypography.bodySmallBase.copyWith(fontSize: rsp(12));
  TextStyle get labelMedium => AppTypography.labelMediumBase.copyWith(fontSize: rsp(12));
  TextStyle get authHeader => AppTypography.authHeaderBase.copyWith(fontSize: rsp(32));
  TextStyle get authLabel => AppTypography.authLabelBase.copyWith(fontSize: rsp(16));
  TextStyle get preferenceLabel => AppTypography.preferenceLabelBase.copyWith(fontSize: rsp(18));
  TextStyle get preferenceTitle => AppTypography.preferenceTitleBase.copyWith(fontSize: rsp(24));
  TextStyle get poppins => AppTypography.poppinsBase;
}
