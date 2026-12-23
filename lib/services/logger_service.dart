import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

/// Centralized logging service for diagnostics, network traffic, and errors.
class LoggerService extends GetxService {
  void info(String message, {String tag = 'OdishaParibar'}) {
    if (kDebugMode) {
      developer.log(message, name: tag, level: 800);
    }
  }

  void warning(String message, {String tag = 'OdishaParibar'}) {
    if (kDebugMode) {
      developer.log('WARN: $message', name: tag, level: 900);
    }
  }

  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    String tag = 'OdishaParibar',
  }) {
    developer.log(
      'ERROR: $message',
      name: tag,
      error: error,
      stackTrace: stackTrace,
      level: 1000,
    );
  }
}
