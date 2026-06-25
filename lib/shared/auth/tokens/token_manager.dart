import 'package:gctl_apps/core/constants/storage/storage_constants.dart';
import 'package:gctl_apps/core/storage/secure/secure_storage_service.dart';

class TokenManager {
  TokenManager({required this._secureStorage});

  final SecureStorageService _secureStorage;

  Future<String?> getAccessToken() => _secureStorage.getAccessToken();

  Future<String?> getRefreshToken() => _secureStorage.getRefreshToken();

  Future<void> saveTokens({
    required String accessToken,
    String? refreshToken,
    String? userId,
  }) async {
    await _secureStorage.saveAccessToken(accessToken);
    if (refreshToken != null) {
      await _secureStorage.saveRefreshToken(refreshToken);
    }
    if (userId != null) {
      await _secureStorage.write(
        key: StorageConstants.secureUserIdKey,
        value: userId,
      );
    }
  }

  Future<void> clearTokens() => _secureStorage.clearAuthTokens();

  Future<bool> hasValidToken() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }
}
