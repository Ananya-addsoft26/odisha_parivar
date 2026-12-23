import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;

import '../services/logger_service.dart';
import '../services/secure_storage_service.dart';

/// Injects JWT Bearer token into outgoing API requests and handles 401 expiry.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    SecureStorageService? storageService,
    LoggerService? logger,
  })  : _storageOverride = storageService,
        _loggerOverride = logger;

  final SecureStorageService? _storageOverride;
  final LoggerService? _loggerOverride;

  SecureStorageService get _storage =>
      _storageOverride ?? Get.find<SecureStorageService>();
  LoggerService get _logger => _loggerOverride ?? Get.find<LoggerService>();

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storage.read(SecureStorageService.keyAccessToken);
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    options.headers['Accept'] = 'application/json';
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      _logger.warning(
        '401 Unauthorized received for ${err.requestOptions.path}; clearing token',
        tag: 'AuthInterceptor',
      );
      await _storage.delete(SecureStorageService.keyAccessToken);
    }
    handler.next(err);
  }
}

/// Logs outgoing HTTP requests, responses, and failures via [LoggerService].
class LoggingInterceptor extends Interceptor {
  LoggingInterceptor({LoggerService? logger}) : _loggerOverride = logger;

  final LoggerService? _loggerOverride;
  LoggerService get _logger => _loggerOverride ?? Get.find<LoggerService>();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _logger.info('--> ${options.method} ${options.uri}', tag: 'HTTP');
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _logger.info(
      '<-- ${response.statusCode} ${response.requestOptions.uri}',
      tag: 'HTTP',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _logger.error(
      '<-- ERR ${err.response?.statusCode ?? '-'} ${err.requestOptions.uri}',
      error: err,
      tag: 'HTTP',
    );
    handler.next(err);
  }
}
