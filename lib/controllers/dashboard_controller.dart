import 'package:get/get.dart';

import 'auth_controller.dart';

/// Controller for the post-login / public-guest dashboard shell (SRS Section 7.3 & 8.2).
class DashboardController extends GetxController {
  final RxBool isGuestMode = false.obs;

  AuthController? get _authController =>
      Get.isRegistered<AuthController>() ? Get.find<AuthController>() : null;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map && args['isGuest'] == true) {
      isGuestMode.value = true;
    } else {
      isGuestMode.value = !(_authController?.isAuthenticated ?? false);
    }
  }
}
