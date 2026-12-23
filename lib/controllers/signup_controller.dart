import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/models/signup_request_model.dart';
import '../navigation/nav_routes.dart';
import '../services/auth_service.dart';
import '../services/logger_service.dart';
import '../utils/dialog_service.dart';

/// State controller managing Pravasi Odia & Organisation registration (SRS Section 1.1 & 5.5).
class SignupController extends GetxController {
  SignupController({
    AuthService? authService,
    LoggerService? logger,
  })  : _authServiceOverride = authService,
        _loggerOverride = logger;

  final AuthService? _authServiceOverride;
  final LoggerService? _loggerOverride;

  AuthService get _authService =>
      _authServiceOverride ?? Get.find<AuthService>();
  LoggerService? get _logger =>
      _loggerOverride ??
      (Get.isRegistered<LoggerService>() ? Get.find<LoggerService>() : null);

  final GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController countryController = TextEditingController(
    text: 'India',
  );
  final TextEditingController cityController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final Rx<RegistrationCategory> selectedCategory =
      RegistrationCategory.pravasiOdiaIndia.obs;
  final RxBool obscurePassword = true.obs;
  final RxBool obscureConfirmPassword = true.obs;
  final RxBool acceptTerms = false.obs;
  final RxBool isLoading = false.obs;
  final RxnString errorMessage = RxnString();

  bool get isOrganisation => selectedCategory.value.isOrganisation;

  void selectCategory(RegistrationCategory category) {
    selectedCategory.value = category;
    if (category == RegistrationCategory.pravasiOdiaIndia &&
        countryController.text.trim().isEmpty) {
      countryController.text = 'India';
    } else if (category == RegistrationCategory.pravasiOdiaOverseas &&
        countryController.text.trim().toLowerCase() == 'india') {
      countryController.clear();
    }
    clearError();
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  void toggleTerms(bool? value) {
    acceptTerms.value = value ?? false;
    clearError();
  }

  void clearError() {
    if (errorMessage.value != null) {
      errorMessage.value = null;
    }
  }

  Future<void> submitRegistration() async {
    clearError();
    if (!(signupFormKey.currentState?.validate() ?? false)) {
      return;
    }

    if (!acceptTerms.value) {
      errorMessage.value = 'val_terms_required'.tr;
      return;
    }

    isLoading.value = true;
    try {
      final request = SignupRequestModel(
        category: selectedCategory.value,
        name: nameController.text,
        email: emailController.text,
        mobile: mobileController.text,
        country: countryController.text,
        city: cityController.text,
        password: passwordController.text,
      );

      final response = await _authService.register(request);
      if (response.success) {
        _logger?.info(
          'Registration submitted for ${request.category.code}',
          tag: 'SignupController',
        );
        await DialogService.showInfoDialog(
          title: 'signup_success_title'.tr,
          message: 'signup_success_body'.tr,
        );
        NavRoutes.offAllToLogin();
      } else {
        final msg = response.message ?? 'signup_failed'.tr;
        errorMessage.value = msg;
        DialogService.showSnackbar(
          title: 'signup_failed'.tr,
          message: msg,
          isError: true,
        );
      }
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    countryController.dispose();
    cityController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
