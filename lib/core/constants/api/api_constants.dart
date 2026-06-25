abstract final class ApiConstants {
  static const String prodBaseUrl = 'https://api.gctl.app/v1';
  static const String stagingBaseUrl = 'https://staging-api.gctl.app/v1';
  static const String devBaseUrl = 'https://dev-api.gctl.app/v1';

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  static const String contentTypeJson = 'application/json';
  static const String acceptJson = 'application/json';

  static const String authorizationHeader = 'Authorization';
  static const String bearerPrefix = 'Bearer';
  static const String contentTypeHeader = 'Content-Type';
  static const String acceptHeader = 'Accept';
}
