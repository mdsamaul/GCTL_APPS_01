import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gctl_apps/app/di/injection/service_locator.dart';
import 'package:gctl_apps/shared/auth/framework/auth_service.dart';
import 'package:gctl_apps/shared/auth/framework/auth_state.dart';
import 'package:gctl_apps/shared/auth/session/session_manager.dart';

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    authService: sl<AuthService>(),
    sessionManager: sl<SessionManager>(),
  );
});

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier({
    required this._authService,
    required SessionManager sessionManager,
  })  : _sessionManager = sessionManager,
        super(sessionManager.state);

  final AuthService _authService;
  final SessionManager _sessionManager;

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await _authService.login(email: email, password: password);
      state = _sessionManager.state;
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    state = _sessionManager.state;
  }
}
