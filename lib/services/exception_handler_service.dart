import 'package:dio/dio.dart';
import 'package:get/get.dart';

import 'logger_service.dart';

/// Centralized error and exception mapper across API calls and uncaught zone errors.
class ExceptionHandlerService extends GetxService {
  LoggerService get _logger => Get.find<LoggerService>();

  /// Converts an arbitrary exception into a safe, user-friendly error message.
  String handleError(Object error, [StackTrace? stackTrace]) {
    _logger.error(
      'Unhandled exception captured',
      error: error,
      stackTrace: stackTrace,
      tag: 'ExceptionHandler',
    );

    if (error is DioException) {
      return _mapDioException(error);
    }
    if (error is FormatException) {
      return 'Invalid response format received from server.';
    }
    return 'Something went wrong. Please try again.';
  }

  String _mapDioException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return 'Connection timed out. Please check your internet and retry.';
      case DioExceptionType.connectionError:
        return 'Unable to reach Odisha Paribar server. Please check your network.';
      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        final data = exception.response?.data;
        if (data is Map<String, dynamic> && data['message'] != null) {
          return data['message'].toString();
        }
        if (statusCode == 401) {
          return 'Invalid credentials or expired session. Please sign in again.';
        }
        if (statusCode == 403) {
          return 'Your account is pending approval or lacks permission.';
        }
        if (statusCode != null && statusCode >= 500) {
          return 'Server error ($statusCode). Please try again later.';
        }
        return 'Request failed (${statusCode ?? 'unknown'}).';
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      case DioExceptionType.badCertificate:
        return 'Secure connection verification failed.';
      case DioExceptionType.unknown:
        return 'Network error occurred. Please try again.';
    }
  }
}
