import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';
import '../controllers/home_controller.dart';
import '../controllers/signup_controller.dart';
import '../controllers/welcome_controller.dart';
import '../view/pages/dashboard_page.dart';
import '../view/pages/home_page.dart';
import '../view/pages/login_page.dart';
import '../view/pages/signup_page.dart';
import '../view/pages/splash_page.dart';
import 'route_path.dart';

/// Centralized GetX route table and feature-level dependency bindings.
class AppRoutes {
  AppRoutes._();

  static final List<GetPage<dynamic>> routes = [
    GetPage<void>(
      name: RoutePath.init,
      page: () => const SplashPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<WelcomeController>(() => WelcomeController());
      }),
      transition: Transition.fadeIn,
    ),
    GetPage<void>(
      name: RoutePath.login,
      page: () => const LoginPage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 350),
    ),
    GetPage<void>(
      name: RoutePath.signup,
      page: () => const SignupPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SignupController>(() => SignupController());
      }),
      transition: Transition.rightToLeftWithFade,
    ),
    GetPage<void>(
      name: RoutePath.home,
      page: () => const HomePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<HomeController>(() => HomeController());
      }),
      transition: Transition.fadeIn,
    ),
    GetPage<void>(
      name: RoutePath.dashboard,
      page: () => const DashboardPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DashboardController>(() => DashboardController());
      }),
      transition: Transition.cupertino,
    ),
  ];
}
