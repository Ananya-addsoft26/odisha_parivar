import 'package:get/get.dart';

import 'route_path.dart';

/// Centralized navigation helper shortcuts wrapping GetX routing.
class NavRoutes {
  NavRoutes._();

  static Future<T?>? toLogin<T>() {
    return Get.toNamed<T>(RoutePath.login);
  }

  static Future<T?>? offAllToLogin<T>() {
    return Get.offAllNamed<T>(RoutePath.login);
  }

  static Future<T?>? toSignup<T>() {
    return Get.toNamed<T>(RoutePath.signup);
  }

  static Future<T?>? toHome<T>({bool isGuest = false}) {
    return Get.toNamed<T>(
      RoutePath.home,
      arguments: {'isGuest': isGuest},
    );
  }

  static Future<T?>? offAllToHome<T>({bool isGuest = false}) {
    return Get.offAllNamed<T>(
      RoutePath.home,
      arguments: {'isGuest': isGuest},
    );
  }

  static Future<T?>? offAllToDashboard<T>({bool isGuest = false}) {
    return offAllToHome<T>(isGuest: isGuest);
  }
}
