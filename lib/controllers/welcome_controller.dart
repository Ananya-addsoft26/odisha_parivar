import 'package:get/get.dart';

import '../navigation/nav_routes.dart';
import '../services/auth_service.dart';
import '../services/logger_service.dart';
import 'auth_controller.dart';

/// Controls the splash screen startup sequence and auth-based redirection.
class WelcomeController extends GetxController {
  WelcomeController({
    this.splashDuration = const Duration(milliseconds: 2200),
    AuthService? authService,
    LoggerService? logger,
  })  : _authServiceOverride = authService,
        _loggerOverride = logger;

  final Duration splashDuration;
  final AuthService? _authServiceOverride;
  final LoggerService? _loggerOverride;

  AuthService get _authService =>
      _authServiceOverride ?? Get.find<AuthService>();
  LoggerService? get _logger =>
      _loggerOverride ??
      (Get.isRegistered<LoggerService>() ? Get.find<LoggerService>() : null);

  final RxBool isRedirecting = false.obs;

  /// Plays splash delay, checks stored authentication status, and navigates.
  Future<void> redirectAtLogin() async {
    if (isRedirecting.value) return;
    isRedirecting.value = true;

    try {
      final results = await Future.wait<dynamic>([
        Future<void>.delayed(splashDuration),
        _authService.isLoggedIn(),
      ]);

      if (isClosed) return;

      final loggedIn = results[1] as bool;
      if (loggedIn) {
        if (Get.isRegistered<AuthController>()) {
          await Get.find<AuthController>().loadSavedSession();
        }
        _logger?.info(
          'Active session found; redirecting to Home',
          tag: 'WelcomeController',
        );
        NavRoutes.offAllToHome(isGuest: false);
      } else {
        _logger?.info(
          'No active session; redirecting to Login',
          tag: 'WelcomeController',
        );
        NavRoutes.offAllToLogin();
      }
    } catch (e, st) {
      _logger?.error(
        'Splash redirect failed; falling back to Login',
        error: e,
        stackTrace: st,
        tag: 'WelcomeController',
      );
      if (!isClosed) {
        NavRoutes.offAllToLogin();
      }
    }
  }
}
