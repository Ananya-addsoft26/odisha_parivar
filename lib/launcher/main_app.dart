import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/theme_controller.dart';
import '../helper/app_route_observer.dart';
import '../helper/app_translations.dart';
import '../navigation/app_routes.dart';
import '../navigation/route_path.dart';
import '../utils/app_themes.dart';
import 'app_flavor.dart';

/// Root widget configuring [ScreenUtilInit] and [GetMaterialApp].
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, _) {
        return Obx(
          () => GetMaterialApp(
            title: AppFlavor.appTitle,
            debugShowCheckedModeBanner: false,
            theme: AppThemes.lightTheme,
            darkTheme: AppThemes.darkTheme,
            themeMode: themeController.themeMode.value,
            translations: AppTranslations(),
            locale: themeController.currentLocale.value,
            fallbackLocale: const Locale('en', 'US'),
            initialRoute: RoutePath.init,
            getPages: AppRoutes.routes,
            navigatorObservers: [AppRouteObserver()],
          ),
        );
      },
    );
  }
}
