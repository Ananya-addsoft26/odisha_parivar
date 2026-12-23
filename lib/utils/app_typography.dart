import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

/// Application text styles aligned with Odisha Paribar visual hierarchy.
class AppTypography {
  AppTypography._();

  static TextStyle get displayLarge => TextStyle(
        fontSize: 28.sp,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: AppColors.textPrimary,
        height: 1.2,
      );

  static TextStyle get headingLarge => TextStyle(
        fontSize: 22.sp,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: AppColors.textPrimary,
        height: 1.25,
      );

  static TextStyle get headingMedium => TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.3,
      );

  static TextStyle get bodyLarge => TextStyle(
        fontSize: 15.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
        height: 1.45,
      );

  static TextStyle get bodyMedium => TextStyle(
        fontSize: 13.5.sp,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.45,
      );

  static TextStyle get labelBold => TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.3,
      );

  static TextStyle get button => TextStyle(
        fontSize: 15.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: AppColors.textOnDark,
      );

  static TextStyle get caption => TextStyle(
        fontSize: 11.5.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.textMuted,
        height: 1.35,
      );
}
