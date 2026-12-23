import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'controllers/auth_controller.dart';
import 'controllers/theme_controller.dart';
import 'launcher/app_flavor.dart';
import 'launcher/http_init.dart';
import 'launcher/main_app.dart';
import 'services/auth_service.dart';
import 'services/exception_handler_service.dart';
import 'services/logger_service.dart';
import 'services/secure_storage_service.dart';

void main() {
  runZonedGuarded(
    _initApp,
    (Object error, StackTrace stackTrace) {
      if (Get.isRegistered<ExceptionHandlerService>()) {
        Get.find<ExceptionHandlerService>().handleError(error, stackTrace);
      } else {
        debugPrint('Uncaught startup error: $error\n$stackTrace');
      }
    },
  );
}

Future<void> _initApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  AppFlavor.setFlavor(
    kReleaseMode ? FlavorEnvironment.production : FlavorEnvironment.development,
  );

  _injectGlobalDependencies();
  initDio();

  runApp(const MainApp());
}

void _injectGlobalDependencies() {
  Get.put<LoggerService>(LoggerService(), permanent: true);
  Get.put<ExceptionHandlerService>(ExceptionHandlerService(), permanent: true);
  Get.put<SecureStorageService>(SecureStorageService(), permanent: true);
  Get.put<AuthService>(AuthService(), permanent: true);
  Get.put<ThemeController>(ThemeController(), permanent: true);
  Get.put<AuthController>(AuthController(), permanent: true);
}
