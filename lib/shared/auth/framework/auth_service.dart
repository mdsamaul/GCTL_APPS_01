import 'package:gctl_apps/app/config/app_config/app_config.dart';
import 'package:gctl_apps/core/network/client/api_client.dart';
import 'package:gctl_apps/core/network/endpoints/api_endpoints.dart';
import 'package:gctl_apps/shared/auth/framework/auth_state.dart';
import 'package:gctl_apps/shared/auth/session/session_manager.dart';
import 'package:gctl_apps/shared/auth/tokens/token_manager.dart';

abstract class AuthService {
  Future<AuthUser> login({
    required String email,
    required String password,
  });

  Future<void> logout();
  Future<AuthUser?> getCurrentUser();
}

class AuthServiceImpl implements AuthService {
  AuthServiceImpl({
    required this._apiClient,
    required TokenManager tokenManager,
    required this._sessionManager,
    required this._appConfig,
  })  : _tokenManager = tokenManager;

  final ApiClient _apiClient;
  final TokenManager _tokenManager;
  final SessionManager _sessionManager;
  final AppConfig _appConfig;

  @override
  Future<AuthUser> login({
    required String email,
    required String password,
  }) async {
    _sessionManager.setLoading(true);
    try {
      if (_appConfig.env.isDev &&
          email == 'admin@gctl.app' &&
          password == 'admin123') {
        return _completeDemoLogin(email);
      }

      final response = await _apiClient.post<Map<String, dynamic>>(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
        fromJson: (json) => json as Map<String, dynamic>,
      );

      final data = response.data ?? {};
      final accessToken = data['accessToken'] as String? ?? '';
      final refreshToken = data['refreshToken'] as String?;
      final userMap = data['user'] as Map<String, dynamic>? ?? {};

      await _tokenManager.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
        userId: userMap['id']?.toString(),
      );

      final user = AuthUser(
        id: userMap['id']?.toString() ?? '',
        email: userMap['email'] as String? ?? email,
        name: userMap['name'] as String? ?? '',
        roles: (userMap['roles'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            const [],
        permissions: (userMap['permissions'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            const [],
      );

      await _sessionManager.setAuthenticated(user);
      _sessionManager.setLoading(false);
      return user;
    } catch (e) {
      _sessionManager.setLoading(false);
      _sessionManager.setError(e.toString());
      rethrow;
    }
  }

  Future<AuthUser> _completeDemoLogin(String email) async {
    await _tokenManager.saveTokens(
      accessToken: 'demo_access_token',
      refreshToken: 'demo_refresh_token',
      userId: '1',
    );

    const user = AuthUser(
      id: '1',
      email: 'admin@gctl.app',
      name: 'Demo Admin',
      roles: ['admin'],
      permissions: ['*'],
    );

    await _sessionManager.setAuthenticated(user);
    _sessionManager.setLoading(false);
    return user;
  }

  @override
  Future<void> logout() async {
    try {
      await _apiClient.post(ApiEndpoints.logout);
    } catch (_) {
      // Ignore logout API errors locally.
    }
    await _sessionManager.setUnauthenticated();
  }

  @override
  Future<AuthUser?> getCurrentUser() async {
    if (_sessionManager.state.user != null) {
      return _sessionManager.state.user;
    }

    final hasToken = await _tokenManager.hasValidToken();
    if (!hasToken) return null;

    try {
      final response = await _apiClient.get<Map<String, dynamic>>(
        ApiEndpoints.me,
        fromJson: (json) => json as Map<String, dynamic>,
      );
      final data = response.data ?? {};
      final user = AuthUser(
        id: data['id']?.toString() ?? '',
        email: data['email'] as String? ?? '',
        name: data['name'] as String? ?? '',
        roles: (data['roles'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            const [],
        permissions: (data['permissions'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            const [],
      );
      await _sessionManager.setAuthenticated(user);
      return user;
    } catch (_) {
      await _sessionManager.setUnauthenticated();
      return null;
    }
  }
}
