import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_typography.dart';

/// Pill-shaped crimson-to-saffron gradient CTA button matching the reference "LOGIN ->".
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.loadingLabel,
    this.trailingIcon = Icons.arrow_forward_rounded,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final String? loadingLabel;
  final IconData? trailingIcon;

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null || isLoading;

    return SizedBox(
      width: double.infinity,
      height: AppDimensions.buttonHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: disabled
              ? LinearGradient(
                  colors: [
                    AppColors.saffronSoft.withValues(alpha: 0.75),
                    AppColors.saffronSoft.withValues(alpha: 0.75),
                  ],
                )
              : AppColors.primaryButtonGradient,
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          boxShadow: disabled
              ? const []
              : [
                  BoxShadow(
                    color: AppColors.primaryCrimson.withValues(alpha: 0.28),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
        ),
        child: ElevatedButton(
          onPressed: disabled ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            disabledBackgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
            ),
          ),
          child: isLoading
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 18.r,
                      height: 18.r,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2.2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.textOnDark,
                        ),
                      ),
                    ),
                    if (loadingLabel != null) ...[
                      SizedBox(width: 10.w),
                      Text(loadingLabel!, style: AppTypography.button),
                    ],
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      label,
                      style: AppTypography.button.copyWith(
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                      ),
                    ),
                    if (trailingIcon != null) ...[
                      SizedBox(width: 8.w),
                      Icon(
                        trailingIcon,
                        size: 18.r,
                        color: AppColors.textOnDark,
                      ),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
