import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gctl_apps/app/router/routes/route_paths.dart';
import 'package:gctl_apps/shared/auth/framework/auth_state.dart';
import 'package:gctl_apps/shared/auth/session/session_manager.dart';

class AuthGuard {
  AuthGuard({required this._sessionManager});

  final SessionManager _sessionManager;

  String? redirect(BuildContext context, GoRouterState state) {
    final isAuthenticated = _sessionManager.state.isAuthenticated;
    final isLoggingIn = state.matchedLocation == RoutePaths.login;
    final isSplash = state.matchedLocation == RoutePaths.splash;

    if (_sessionManager.state.status == AuthStatus.unknown) {
      return null;
    }

    if (!isAuthenticated && !isLoggingIn && !isSplash) {
      return RoutePaths.login;
    }

    if (isAuthenticated && (isLoggingIn || isSplash)) {
      return RoutePaths.dashboard;
    }

    return null;
  }
}
