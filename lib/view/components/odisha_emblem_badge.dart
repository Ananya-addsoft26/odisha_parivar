import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/app_colors.dart';
import 'konark_chakra_painter.dart';

/// Circular heritage emblem representing the Directorate of Odisha Paribar seal.
class OdishaEmblemBadge extends StatelessWidget {
  const OdishaEmblemBadge({
    super.key,
    this.size = 72,
    this.darkBackground = true,
  });

  final double size;
  final bool darkBackground;

  @override
  Widget build(BuildContext context) {
    final scaled = size.r;
    return Container(
      width: scaled,
      height: scaled,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: darkBackground
            ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primaryCrimson,
                  AppColors.primaryMaroonDark,
                ],
              )
            : const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.cardSurface,
                  AppColors.creamSurface,
                ],
              ),
        border: Border.all(
          color: darkBackground
              ? AppColors.goldHighlight.withValues(alpha: 0.75)
              : AppColors.primaryMaroon.withValues(alpha: 0.25),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryMaroonDark.withValues(alpha: 0.18),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(scaled * 0.82, scaled * 0.82),
            painter: KonarkChakraPainter(
              color: darkBackground
                  ? AppColors.goldHighlight
                  : AppColors.primaryMaroon,
              opacity: darkBackground ? 0.38 : 0.22,
              strokeWidth: 1.3,
            ),
          ),
          Icon(
            Icons.account_balance_rounded,
            size: scaled * 0.38,
            color: darkBackground
                ? AppColors.textOnDark
                : AppColors.primaryMaroon,
          ),
        ],
      ),
    );
  }
}
