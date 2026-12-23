import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/welcome_controller.dart';
import '../../utils/app_colors.dart';
import '../components/konark_chakra_painter.dart';
import '../components/odisha_emblem_badge.dart';

/// Animated splash screen matching the Odisha Paribar reference portal identity.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.90, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );

    _animationController.forward();
    Get.find<WelcomeController>().redirectAtLogin();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Stack(
        children: [
          // Soft warm radial ambient glow behind hero
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.1),
                  radius: 0.95,
                  colors: [
                    AppColors.creamSurface,
                    AppColors.scaffoldBackground,
                  ],
                ),
              ),
            ),
          ),

          // Subtle Konark Chakra watermark
          Positioned(
            top: 60.h,
            right: -95.w,
            child: CustomPaint(
              size: Size(270.r, 270.r),
              painter: const KonarkChakraPainter(
                color: AppColors.filigreeGold,
                opacity: 0.14,
                strokeWidth: 1.5,
              ),
            ),
          ),
          Positioned(
            bottom: 70.h,
            left: -85.w,
            child: CustomPaint(
              size: Size(230.r, 230.r),
              painter: const KonarkChakraPainter(
                color: AppColors.primaryCrimson,
                opacity: 0.08,
                strokeWidth: 1.4,
              ),
            ),
          ),

          Column(
            children: [
              const SafeArea(
                bottom: false,
                child: OdishaBorderStrip(height: 10),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    children: [
                      const Spacer(flex: 2),
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: ScaleTransition(
                          scale: _scaleAnimation,
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.cardSurface,
                              borderRadius: BorderRadius.circular(22.r),
                              border: Border.all(
                                color: AppColors.warmBorder,
                                width: 1.2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primaryMaroonDark
                                      .withValues(alpha: 0.08),
                                  blurRadius: 28,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: CustomPaint(
                              painter: const CornerFiligreePainter(),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 22.w,
                                  vertical: 30.h,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const OdishaEmblemBadge(
                                      size: 82,
                                      darkBackground: false,
                                    ),
                                    SizedBox(height: 16.h),
                                    Text(
                                      'ଓଡ଼ିଶା ପରିବାର',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryCrimson,
                                      ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      'Odisha Paribar',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 25.sp,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.primaryMaroon,
                                        letterSpacing: -0.3,
                                      ),
                                    ),
                                    SizedBox(height: 14.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 26.w,
                                          height: 1.2,
                                          color: AppColors.warmBorder,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 8.w,
                                          ),
                                          child: Text(
                                            'ODISHA PARIBAR',
                                            style: TextStyle(
                                              fontSize: 10.sp,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 1.4,
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: 26.w,
                                          height: 1.2,
                                          color: AppColors.warmBorder,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 12.h),
                                    Text(
                                      'preserving_label'.tr,
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontStyle: FontStyle.italic,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.saffronOrange,
                                      ),
                                    ),
                                    ShaderMask(
                                      shaderCallback: (bounds) => AppColors
                                          .headlineGradient
                                          .createShader(bounds),
                                      child: Text(
                                        'odishas_title'.tr,
                                        style: TextStyle(
                                          fontSize: 38.sp,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                          height: 1.1,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      'pillars_subtitle'.tr,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 13.5.sp,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryMaroon,
                                      ),
                                    ),
                                    SizedBox(height: 10.h),
                                    Text.rich(
                                      TextSpan(
                                        text: 'connecting_prefix'.tr,
                                        style: TextStyle(
                                          fontSize: 13.sp,
                                          fontStyle: FontStyle.italic,
                                          color: AppColors.textSecondary,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: 'connecting_odia'.tr,
                                            style: const TextStyle(
                                              color: AppColors.saffronOrange,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          TextSpan(
                                            text: 'connecting_suffix'.tr,
                                          ),
                                        ],
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(flex: 2),
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: Column(
                          children: [
                            SizedBox(
                              width: 170.w,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(50.r),
                                child: const LinearProgressIndicator(
                                  minHeight: 4,
                                  backgroundColor: AppColors.creamSurface,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    AppColors.saffronOrange,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              'splash_loading'.tr,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
              const OdishaBorderStrip(height: 10),
              Container(
                width: double.infinity,
                color: AppColors.primaryMaroonDark,
                padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 12.h),
                child: SafeArea(
                  top: false,
                  child: Text(
                    '${'govt_of_odisha'.tr} • ${'department_name'.tr}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10.5.sp,
                      color: AppColors.textOnDarkMuted,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
