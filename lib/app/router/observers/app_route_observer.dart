import 'package:flutter/material.dart';
import 'package:gctl_apps/core/utils/logger/app_logger.dart';

class AppRouteObserver extends NavigatorObserver {
  AppRouteObserver({AppLogger? logger}) : _logger = logger ?? AppLogger();

  final AppLogger _logger;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _logger.debug('Route push: ${route.settings.name ?? route.settings}');
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _logger.debug('Route pop: ${route.settings.name ?? route.settings}');
    super.didPop(route, previousRoute);
  }
}
