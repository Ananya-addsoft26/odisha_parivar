import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/models/login_request_model.dart';
import '../data/models/user_model.dart';
import '../navigation/nav_routes.dart';
import '../services/auth_service.dart';
import '../services/logger_service.dart';
import '../utils/dialog_service.dart';

/// Portal sign-in category selector matching the reference login card.
enum LoginPortalType {
  pravasiOrOrganisation,
  governmentCms,
}

/// State controller managing authentication, role selector, session state, and logout.
class AuthController extends GetxController {
  AuthController({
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

  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final TextEditingController identifierController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxBool obscurePassword = true.obs;
  final RxBool rememberMe = false.obs;
  final Rx<LoginPortalType> selectedPortalType =
      LoginPortalType.pravasiOrOrganisation.obs;
  final RxnString errorMessage = RxnString();
  final Rxn<UserModel> currentUser = Rxn<UserModel>();

  bool get isAuthenticated => currentUser.value != null;

  void selectPortalType(LoginPortalType type) {
    selectedPortalType.value = type;
    clearError();
  }

  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void clearError() {
    if (errorMessage.value != null) {
      errorMessage.value = null;
    }
  }

  Future<void> loadSavedSession() async {
    currentUser.value = await _authService.getSavedUser();
  }

  /// Validates form inputs and authenticates via [AuthService] (SRS UC-AUTH-01 & 02).
  Future<void> login() async {
    clearError();
    if (!(loginFormKey.currentState?.validate() ?? false)) {
      return;
    }

    isLoading.value = true;
    try {
      final request = LoginRequestModel(
        identifier: identifierController.text.trim(),
        password: passwordController.text,
        portalType: selectedPortalType.value == LoginPortalType.governmentCms
            ? 'GOVERNMENT_CMS'
            : 'PRAVASI_OR_ORGANISATION',
      );

      final response = await _authService.login(request);
      if (response.success && response.data != null) {
        currentUser.value = response.data!.user;
        _logger?.info(
          'Authenticated user role: ${response.data!.user.role.code}',
          tag: 'AuthController',
        );
        NavRoutes.offAllToHome(isGuest: false);
      } else {
        final msg = response.message ?? 'login_failed'.tr;
        errorMessage.value = msg;
        DialogService.showSnackbar(
          title: 'login_failed'.tr,
          message: msg,
          isError: true,
        );
      }
    } finally {
      isLoading.value = false;
    }
  }

  /// Opens the Public Access home screen without authentication (SRS Section 8.1 & 8.3).
  void continueAsGuest() {
    currentUser.value = null;
    NavRoutes.offAllToHome(isGuest: true);
  }

  void openForgotPasswordInfo() {
    DialogService.showInfoDialog(
      title: 'forgot_info_title'.tr,
      message: 'forgot_info_body'.tr,
    );
  }

  void openRegistrationInfo() {
    NavRoutes.toSignup();
  }

  /// Clears user session and returns to Login (SRS UC-AUTH-04).
  Future<void> logout() async {
    await _authService.logout();
    currentUser.value = null;
    passwordController.clear();
    NavRoutes.offAllToLogin();
  }

  @override
  void onClose() {
    identifierController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
