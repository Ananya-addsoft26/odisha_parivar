import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../data/api_client.dart';
import '../helper/http_interceptors.dart';
import 'app_flavor.dart';

/// Configures the global [Dio] instance and registers [ApiClient] in GetX DI.
Dio initDio() {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppFlavor.baseUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 20),
      headers: const {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  dio.interceptors.add(AuthInterceptor());
  if (AppFlavor.enableHttpLogs) {
    dio.interceptors.add(LoggingInterceptor());
  }

  Get.put<Dio>(dio, permanent: true);
  Get.put<ApiClient>(ApiClient(dio), permanent: true);
  return dio;
}
