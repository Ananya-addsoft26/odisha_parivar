import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/theme_controller.dart';
import '../../utils/app_colors.dart';

/// Segmented English / Odia / Hindi language toggle matching the reference portal header.
class LanguageToggleChip extends StatelessWidget {
  const LanguageToggleChip({
    super.key,
    this.onDarkBackground = false,
  });

  final bool onDarkBackground;

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Obx(() {
      final code = themeController.currentLanguageCode;
      return Container(
        padding: EdgeInsets.all(2.5.r),
        decoration: BoxDecoration(
          color: onDarkBackground
              ? Colors.white.withValues(alpha: 0.14)
              : AppColors.cardSurface,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: onDarkBackground
                ? Colors.white.withValues(alpha: 0.28)
                : AppColors.inputBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SegmentItem(
              label: 'English',
              selected: code == 'en',
              onDarkBackground: onDarkBackground,
              onTap: () => themeController.setLocaleByCode('en'),
            ),
            _SegmentItem(
              label: 'ଓଡ଼ିଆ',
              selected: code == 'or',
              onDarkBackground: onDarkBackground,
              onTap: () => themeController.setLocaleByCode('or'),
            ),
            _SegmentItem(
              label: 'हिंदी',
              selected: code == 'hi',
              onDarkBackground: onDarkBackground,
              onTap: () => themeController.setLocaleByCode('hi'),
            ),
          ],
        ),
      );
    });
  }
}

class _SegmentItem extends StatelessWidget {
  const _SegmentItem({
    required this.label,
    required this.selected,
    required this.onDarkBackground,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool onDarkBackground;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 7.5.w, vertical: 4.5.h),
        decoration: BoxDecoration(
          color: selected
              ? (onDarkBackground
                  ? AppColors.saffronOrange
                  : AppColors.primaryMaroon)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(7.r),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10.5.sp,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? AppColors.textOnDark
                : (onDarkBackground
                    ? AppColors.textOnDarkMuted
                    : AppColors.textPrimary),
          ),
        ),
      ),
    );
  }
}
