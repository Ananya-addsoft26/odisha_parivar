import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Responsive spacing, radius, and sizing constants powered by ScreenUtil.
class AppDimensions {
  AppDimensions._();

  // Spacing
  static double get xs => 4.w;
  static double get sm => 8.w;
  static double get md => 16.w;
  static double get lg => 24.w;
  static double get xl => 32.w;
  static double get xxl => 48.w;

  // Vertical spacing
  static double get vXs => 4.h;
  static double get vSm => 8.h;
  static double get vMd => 16.h;
  static double get vLg => 24.h;
  static double get vXl => 32.h;

  // Corner radii
  static double get radiusSm => 8.r;
  static double get radiusMd => 12.r;
  static double get radiusLg => 16.r;
  static double get radiusXl => 24.r;
  static double get radiusPill => 100.r;

  // Component heights
  static double get buttonHeight => 50.h;
  static double get inputHeight => 52.h;

  // Icon sizes
  static double get iconSm => 18.r;
  static double get iconMd => 22.r;
  static double get iconLg => 28.r;
}
