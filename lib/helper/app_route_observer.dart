import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/logger_service.dart';

/// Observes GetX route transitions for diagnostics and analytics.
class AppRouteObserver extends NavigatorObserver {
  LoggerService? get _logger =>
      Get.isRegistered<LoggerService>() ? Get.find<LoggerService>() : null;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _logger?.info(
      'Route pushed: ${route.settings.name ?? route.runtimeType}',
      tag: 'Navigation',
    );
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    _logger?.info(
      'Route replaced: ${newRoute?.settings.name ?? newRoute.runtimeType}',
      tag: 'Navigation',
    );
  }
}
