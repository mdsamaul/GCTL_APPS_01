import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gctl_apps/core/constants/storage/storage_constants.dart';

class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
            );

  final FlutterSecureStorage _storage;

  Future<void> write({
    required String key,
    required String value,
  }) async {
    await _storage.write(key: key, value: value);
  }

  Future<String?> read({required String key}) => _storage.read(key: key);

  Future<void> delete({required String key}) => _storage.delete(key: key);

  Future<void> deleteAll() => _storage.deleteAll();

  Future<String?> getAccessToken() =>
      read(key: StorageConstants.secureTokenKey);

  Future<void> saveAccessToken(String token) => write(
        key: StorageConstants.secureTokenKey,
        value: token,
      );

  Future<String?> getRefreshToken() =>
      read(key: StorageConstants.secureRefreshTokenKey);

  Future<void> saveRefreshToken(String token) => write(
        key: StorageConstants.secureRefreshTokenKey,
        value: token,
      );

  Future<void> clearAuthTokens() async {
    await delete(key: StorageConstants.secureTokenKey);
    await delete(key: StorageConstants.secureRefreshTokenKey);
    await delete(key: StorageConstants.secureUserIdKey);
  }
}
