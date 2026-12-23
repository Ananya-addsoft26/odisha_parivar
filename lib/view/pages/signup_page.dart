import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/signup_controller.dart';
import '../../data/models/signup_request_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_typography.dart';
import '../../utils/validators.dart';
import '../components/custom_text_field.dart';
import '../components/konark_chakra_painter.dart';
import '../components/language_toggle_chip.dart';
import '../components/odisha_emblem_badge.dart';
import '../components/primary_button.dart';

/// Clean mobile registration screen supporting Pravasi Odia & Organisation categories.
class SignupPage extends GetView<SignupController> {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Stack(
          children: [
            Positioned(
              top: -50.h,
              right: -75.w,
              child: CustomPaint(
                size: Size(210.r, 210.r),
                painter: const KonarkChakraPainter(
                  color: AppColors.filigreeGold,
                  opacity: 0.08,
                  strokeWidth: 1.3,
                ),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  _buildTopBar(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 24.h),
                      child: Column(
                        children: [
                          _buildSignupCard(),
                          SizedBox(height: 18.h),
                          _buildBottomSignInLink(),
                          SizedBox(height: 8.h),
                          Text(
                            'govt_of_odisha'.tr,
                            textAlign: TextAlign.center,
                            style: AppTypography.caption,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Get.back<void>(),
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 19.r,
              color: AppColors.primaryMaroon,
            ),
            tooltip: 'Back',
          ),
          const OdishaEmblemBadge(size: 34, darkBackground: false),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'signup_title'.tr,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryMaroon,
                    height: 1.15,
                  ),
                ),
                Text(
                  'app_name'.tr,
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
      ),
    );
  }

  Widget _buildSignupCard() {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 24.h),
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
        key: controller.signupFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'signup_heading'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryMaroon,
                letterSpacing: -0.2,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              'signup_subtitle'.tr,
              textAlign: TextAlign.center,
              style: AppTypography.bodyMedium,
            ),
            SizedBox(height: 20.h),

            Text(
              'reg_category_label'.tr,
              style: TextStyle(
                fontSize: 10.5.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.9,
                color: AppColors.textMuted,
              ),
            ),
            SizedBox(height: 8.h),

            // 2x2 Registration Category Grid
            Obx(() {
              final selected = controller.selectedCategory.value;
              return GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 8.h,
                crossAxisSpacing: 8.w,
                childAspectRatio: 2.9,
                children: RegistrationCategory.values.map((cat) {
                  final isSelected = selected == cat;
                  return _CategoryChip(
                    label: cat.labelKey.tr,
                    isSelected: isSelected,
                    onTap: () => controller.selectCategory(cat),
                  );
                }).toList(),
              );
            }),

            SizedBox(height: 18.h),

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
              final isOrg = controller.isOrganisation;
              return CustomTextField(
                controller: controller.nameController,
                label: isOrg ? 'org_name_label'.tr : 'full_name_label'.tr,
                hint: isOrg ? 'org_name_hint'.tr : 'full_name_hint'.tr,
                prefixIcon: isOrg
                    ? Icons.apartment_rounded
                    : Icons.person_outline_rounded,
                isRequired: true,
                validator: (val) =>
                    Validators.requiredText(val, 'val_name_required'),
                onChanged: (_) => controller.clearError(),
              );
            }),
            SizedBox(height: 14.h),

            CustomTextField(
              controller: controller.emailController,
              label: 'email_label'.tr,
              hint: 'email_hint'.tr,
              prefixIcon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              isRequired: true,
              validator: Validators.email,
              onChanged: (_) => controller.clearError(),
            ),
            SizedBox(height: 14.h),

            CustomTextField(
              controller: controller.mobileController,
              label: 'mobile_label'.tr,
              hint: 'mobile_hint'.tr,
              prefixIcon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              isRequired: true,
              validator: Validators.mobile,
              onChanged: (_) => controller.clearError(),
            ),
            SizedBox(height: 14.h),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: controller.countryController,
                    label: 'country_label'.tr,
                    hint: 'country_hint'.tr,
                    prefixIcon: Icons.public_rounded,
                    isRequired: true,
                    validator: (val) =>
                        Validators.requiredText(val, 'val_country_required'),
                    onChanged: (_) => controller.clearError(),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: CustomTextField(
                    controller: controller.cityController,
                    label: 'city_label'.tr,
                    hint: 'city_hint'.tr,
                    prefixIcon: Icons.location_city_rounded,
                    isRequired: true,
                    validator: (val) =>
                        Validators.requiredText(val, 'val_city_required'),
                    onChanged: (_) => controller.clearError(),
                  ),
                ),
              ],
            ),
            SizedBox(height: 14.h),

            Obx(
              () => CustomTextField(
                controller: controller.passwordController,
                label: 'password_label'.tr,
                hint: 'password_hint'.tr,
                prefixIcon: Icons.lock_outline_rounded,
                isRequired: true,
                obscureText: controller.obscurePassword.value,
                validator: Validators.password,
                onChanged: (_) => controller.clearError(),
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
            SizedBox(height: 14.h),

            Obx(
              () => CustomTextField(
                controller: controller.confirmPasswordController,
                label: 'confirm_password_label'.tr,
                hint: 'confirm_password_hint'.tr,
                prefixIcon: Icons.lock_reset_rounded,
                isRequired: true,
                obscureText: controller.obscureConfirmPassword.value,
                textInputAction: TextInputAction.done,
                validator: (val) => Validators.confirmPassword(
                  val,
                  controller.passwordController.text,
                ),
                onChanged: (_) => controller.clearError(),
                suffixIcon: IconButton(
                  onPressed: controller.toggleConfirmPasswordVisibility,
                  icon: Icon(
                    controller.obscureConfirmPassword.value
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 19.r,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
            ),
            SizedBox(height: 14.h),

            Obx(
              () => InkWell(
                onTap: () =>
                    controller.toggleTerms(!controller.acceptTerms.value),
                borderRadius: BorderRadius.circular(8.r),
                child: Row(
                  children: [
                    SizedBox(
                      width: 22.r,
                      height: 22.r,
                      child: Checkbox(
                        value: controller.acceptTerms.value,
                        onChanged: controller.toggleTerms,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          text: 'accept_terms_prefix'.tr,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.textSecondary,
                          ),
                          children: [
                            TextSpan(
                              text: 'terms_conditions'.tr,
                              style: const TextStyle(
                                color: AppColors.primaryCrimson,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20.h),

            Obx(
              () => PrimaryButton(
                label: 'create_account_btn'.tr,
                loadingLabel: 'creating_account_btn'.tr,
                isLoading: controller.isLoading.value,
                onPressed: controller.submitRegistration,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomSignInLink() {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          'already_have_account'.tr,
          style: TextStyle(
            fontSize: 13.sp,
            color: AppColors.textSecondary,
          ),
        ),
        GestureDetector(
          onTap: () => Get.back<void>(),
          child: Text(
            'sign_in_link'.tr,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.saffronOrange,
            ),
          ),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.rolePillGradient : null,
          color: isSelected ? null : AppColors.creamSurface,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : AppColors.warmBorder.withValues(alpha: 0.7),
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 11.sp,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
            color: isSelected ? AppColors.textOnDark : AppColors.primaryMaroon,
          ),
        ),
      ),
    );
  }
}
