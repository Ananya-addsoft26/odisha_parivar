import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import '../../utils/validators.dart';
import '../components/custom_text_field.dart';
import '../components/konark_chakra_painter.dart';
import '../components/language_toggle_chip.dart';
import '../components/odisha_emblem_badge.dart';
import '../components/primary_button.dart';

/// Clean, focused mobile Login screen following the Odisha Paribar reference palette.
class LoginPage extends GetView<AuthController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Stack(
          children: [
            // Subtle Konark watermark in top-right background
            Positioned(
              top: -50.h,
              right: -75.w,
              child: CustomPaint(
                size: Size(220.r, 220.r),
                painter: const KonarkChakraPainter(
                  color: AppColors.filigreeGold,
                  opacity: 0.08,
                  strokeWidth: 1.3,
                ),
              ),
            ),

            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 14.h,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 28.h,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildTopBar(),
                            const Spacer(),
                            SizedBox(height: 16.h),
                            _buildLoginCard(),
                            SizedBox(height: 18.h),
                            _buildBottomActions(),
                            const Spacer(),
                            SizedBox(height: 10.h),
                            Text(
                              'govt_of_odisha'.tr,
                              textAlign: TextAlign.center,
                              style: AppTypography.caption,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        const OdishaEmblemBadge(size: 38, darkBackground: false),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'app_name'.tr,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryMaroon,
                  height: 1.15,
                ),
              ),
              Text(
                'app_name_odia'.tr,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.saffronOrange,
                ),
              ),
            ],
          ),
        ),
        const LanguageToggleChip(onDarkBackground: false),
      ],
    );
  }

  Widget _buildLoginCard() {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 26.h, 20.w, 24.h),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.warmBorder.withValues(alpha: 0.7)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryMaroonDark.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Form(
        key: controller.loginFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'welcome_back'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryMaroon,
                letterSpacing: -0.3,
              ),
            ),
            SizedBox(height: 6.h),
            Text.rich(
              TextSpan(
                text: 'sign_in_continue_prefix'.tr,
                style: AppTypography.bodyMedium,
                children: [
                  TextSpan(
                    text: '${'app_name'.tr}.',
                    style: const TextStyle(
                      color: AppColors.saffronOrange,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 22.h),

            // Clean segmented role switcher
            Obx(() {
              final selected = controller.selectedPortalType.value;
              return Container(
                padding: EdgeInsets.all(4.r),
                decoration: BoxDecoration(
                  color: AppColors.creamSurface,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.warmBorder.withValues(alpha: 0.55),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _CleanRoleTab(
                        icon: Icons.person_outline_rounded,
                        label: 'role_pravasi_title'.tr,
                        isSelected:
                            selected == LoginPortalType.pravasiOrOrganisation,
                        onTap: () => controller.selectPortalType(
                          LoginPortalType.pravasiOrOrganisation,
                        ),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: _CleanRoleTab(
                        icon: Icons.account_balance_outlined,
                        label: 'role_govt_title'.tr,
                        isSelected: selected == LoginPortalType.governmentCms,
                        onTap: () => controller.selectPortalType(
                          LoginPortalType.governmentCms,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),

            SizedBox(height: 20.h),

            Obx(() {
              final err = controller.errorMessage.value;
              if (err == null) return const SizedBox.shrink();
              return Container(
                margin: EdgeInsets.only(bottom: 16.h),
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.errorSurface,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: AppColors.error.withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      size: 17.r,
                      color: AppColors.error,
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        err,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.error,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),

            Obx(() {
              final isGovt = controller.selectedPortalType.value ==
                  LoginPortalType.governmentCms;
              return CustomTextField(
                controller: controller.identifierController,
                label: 'identifier_label'.tr,
                hint: isGovt ? 'govt_identifier_hint'.tr : 'identifier_hint'.tr,
                prefixIcon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                validator: Validators.emailOrMobile,
                onChanged: (_) => controller.clearError(),
              );
            }),
            SizedBox(height: 16.h),

            Obx(
              () => CustomTextField(
                controller: controller.passwordController,
                label: 'password_label'.tr,
                hint: 'password_hint'.tr,
                prefixIcon: Icons.lock_outline_rounded,
                obscureText: controller.obscurePassword.value,
                textInputAction: TextInputAction.done,
                validator: Validators.password,
                onChanged: (_) => controller.clearError(),
                onFieldSubmitted: (_) => controller.login(),
                suffixIcon: IconButton(
                  onPressed: controller.togglePasswordVisibility,
                  icon: Icon(
                    controller.obscurePassword.value
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 19.r,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(
                  () => InkWell(
                    onTap: () =>
                        controller.toggleRememberMe(!controller.rememberMe.value),
                    borderRadius: BorderRadius.circular(6.r),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 20.r,
                          height: 20.r,
                          child: Checkbox(
                            value: controller.rememberMe.value,
                            onChanged: controller.toggleRememberMe,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                        SizedBox(width: 7.w),
                        Text(
                          'remember_me'.tr,
                          style: TextStyle(
                            fontSize: 12.5.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: controller.openForgotPasswordInfo,
                  child: Text(
                    'forgot_password'.tr,
                    style: TextStyle(
                      fontSize: 12.5.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryCrimson,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 22.h),

            Obx(
              () => PrimaryButton(
                label: 'sign_in'.tr,
                loadingLabel: 'signing_in'.tr,
                isLoading: controller.isLoading.value,
                onPressed: controller.login,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomActions() {
    return Column(
      children: [
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 4.w,
          children: [
            Text(
              'new_to_portal'.tr,
              style: TextStyle(
                fontSize: 13.sp,
                color: AppColors.textSecondary,
              ),
            ),
            GestureDetector(
              onTap: controller.openRegistrationInfo,
              child: Text(
                'register_here'.tr,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.saffronOrange,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        TextButton.icon(
          onPressed: controller.continueAsGuest,
          icon: Icon(
            Icons.public_rounded,
            size: 16.r,
            color: AppColors.primaryCrimson,
          ),
          label: Text(
            'visit_public_portal'.tr,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryCrimson,
            ),
          ),
        ),
      ],
    );
  }
}

class _CleanRoleTab extends StatelessWidget {
  const _CleanRoleTab({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.rolePillGradient : null,
          color: isSelected ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(9.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16.r,
              color: isSelected ? AppColors.textOnDark : AppColors.textSecondary,
            ),
            SizedBox(width: 6.w),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5.sp,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                  color:
                      isSelected ? AppColors.textOnDark : AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
