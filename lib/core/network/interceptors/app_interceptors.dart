import 'package:dio/dio.dart';
import 'package:gctl_apps/core/constants/api/api_constants.dart';
import 'package:gctl_apps/core/utils/logger/app_logger.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.getAccessToken,
    this.logger,
  });

  final Future<String?> Function() getAccessToken;
  final AppLogger? logger;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers[ApiConstants.authorizationHeader] =
          '${ApiConstants.bearerPrefix} $token';
    }
    handler.next(options);
  }
}

class LoggingInterceptor extends Interceptor {
  LoggingInterceptor({required this.logger, this.logBody = true});

  final AppLogger logger;
  final bool logBody;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    logger.debug(
      'REQUEST [${options.method}] ${options.uri}',
    );
    if (logBody && options.data != null) {
      logger.debug('Body: ${options.data}');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.debug(
      'RESPONSE [${response.statusCode}] ${response.requestOptions.uri}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.error(
      'ERROR [${err.response?.statusCode}] ${err.requestOptions.uri}',
      error: err.message,
    );
    handler.next(err);
  }
}

class ErrorInterceptor extends Interceptor {
  ErrorInterceptor({this.onUnauthorized});

  final void Function()? onUnauthorized;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      onUnauthorized?.call();
    }
    handler.next(err);
  }
}
