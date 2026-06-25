import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:gctl_apps/shared/auth/framework/auth_state.dart';
import 'package:gctl_apps/shared/auth/tokens/token_manager.dart';

class SessionManager extends ChangeNotifier {
  SessionManager({required this._tokenManager});

  final TokenManager _tokenManager;
  AuthState _state = const AuthState();

  AuthState get state => _state;

  Future<void> init() async {
    final hasToken = await _tokenManager.hasValidToken();
    _state = _state.copyWith(
      status: hasToken ? AuthStatus.authenticated : AuthStatus.unauthenticated,
    );
    notifyListeners();
  }

  Future<void> setAuthenticated(AuthUser user) async {
    _state = AuthState(status: AuthStatus.authenticated, user: user);
    notifyListeners();
  }

  Future<void> setUnauthenticated() async {
    await _tokenManager.clearTokens();
    _state = const AuthState(status: AuthStatus.unauthenticated);
    notifyListeners();
  }

  void setLoading(bool isLoading) {
    _state = _state.copyWith(isLoading: isLoading);
    notifyListeners();
  }

  void setError(String? message) {
    _state = _state.copyWith(errorMessage: message);
    notifyListeners();
  }

  void onUnauthorized() {
    unawaited(setUnauthenticated());
  }
}
