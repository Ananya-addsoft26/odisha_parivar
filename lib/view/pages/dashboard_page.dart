import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../controllers/dashboard_controller.dart';
import '../../navigation/nav_routes.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_dimensions.dart';
import '../../utils/app_typography.dart';
import '../components/language_toggle_chip.dart';

/// Post-login / Public-access dashboard shell aligned with SRS Section 7.3 & 8.2.
class DashboardPage extends GetView<DashboardController> {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text('dashboard_title'.tr),
        actions: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: LanguageToggleChip(onDarkBackground: true),
          ),
          SizedBox(width: 8.w),
          Obx(
            () => IconButton(
              tooltip: controller.isGuestMode.value
                  ? 'sign_in_prompt'.tr
                  : 'sign_out'.tr,
              icon: Icon(
                controller.isGuestMode.value
                    ? Icons.login_rounded
                    : Icons.logout_rounded,
              ),
              onPressed: () {
                if (controller.isGuestMode.value) {
                  NavRoutes.offAllToLogin();
                } else {
                  authController.logout();
                }
              },
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Obx(() {
          final isGuest = controller.isGuestMode.value;
          final user = authController.currentUser.value;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(18.w),
                decoration: BoxDecoration(
                  gradient: AppColors.heritageHeaderGradient,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.saffronTerracotta,
                        borderRadius:
                            BorderRadius.circular(AppDimensions.radiusPill),
                      ),
                      child: Text(
                        isGuest
                            ? 'guest_mode_badge'.tr
                            : 'member_mode_badge'.tr,
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textOnDark,
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      isGuest
                          ? 'app_name'.tr
                          : 'Welcome, ${user?.name ?? 'Member'}',
                      style: AppTypography.headingLarge.copyWith(
                        color: AppColors.textOnDark,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      isGuest
                          ? 'pillars_subtitle'.tr
                          : '${user?.role.displayName ?? ''} • ${user?.email ?? ''}',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.textOnDarkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12.h,
                  crossAxisSpacing: 12.w,
                  childAspectRatio: 1.25,
                  children: const [
                    _ServiceCard(
                      icon: Icons.event_available_rounded,
                      title: 'Events & Media',
                      subtitle: 'Cultural programmes & calendar',
                    ),
                    _ServiceCard(
                      icon: Icons.location_on_outlined,
                      title: 'Nearby Services',
                      subtitle: 'GPS-enabled Odisha facilities',
                    ),
                    _ServiceCard(
                      icon: Icons.public_rounded,
                      title: 'Global Directory',
                      subtitle: 'Odia Associations & Trusts',
                    ),
                    _ServiceCard(
                      icon: Icons.support_agent_rounded,
                      title: 'Grievances & Help',
                      subtitle: 'Contact Centre & AI Assistant',
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(14.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: AppColors.softTintSurface,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(color: AppColors.warmBorder),
              ),
              child: Icon(
                icon,
                color: AppColors.saffronTerracotta,
                size: 22.r,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              title,
              style: AppTypography.labelBold,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 2.h),
            Text(
              subtitle,
              style: AppTypography.caption,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
