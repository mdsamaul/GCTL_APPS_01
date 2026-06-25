class AppException implements Exception {
  const AppException({
    this.message = 'Unexpected error',
    this.code,
    this.statusCode,
  });

  final String message;
  final String? code;
  final int? statusCode;

  @override
  String toString() => 'AppException($code): $message';
}

class NetworkException extends AppException {
  const NetworkException({
    super.message = 'Network error',
    super.code,
    super.statusCode,
  });
}

class ServerException extends AppException {
  const ServerException({
    super.message = 'Server error',
    super.code,
    super.statusCode,
  });
}

class CacheException extends AppException {
  const CacheException({super.message = 'Cache error', super.code});
}

class AuthException extends AppException {
  const AuthException({
    super.message = 'Unauthorized',
    super.code,
    super.statusCode,
  });
}

class ValidationException extends AppException {
  const ValidationException({super.message = 'Invalid input', super.code});
}
