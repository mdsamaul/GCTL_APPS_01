import 'package:dio/dio.dart';
import 'package:gctl_apps/core/constants/api/api_constants.dart';
import 'package:gctl_apps/core/errors/exceptions/app_exception.dart';
import 'package:gctl_apps/core/network/interceptors/app_interceptors.dart';
import 'package:gctl_apps/core/network/models/api_response.dart';
import 'package:gctl_apps/core/utils/logger/app_logger.dart';

class ApiClient {
  ApiClient({
    required this._dio,
    required AppLogger logger,
  })  : _logger = logger;

  final Dio _dio;
  final AppLogger _logger;

  Dio get dio => _dio;

  static Dio createDio({
    required String baseUrl,
    required AppLogger logger,
    required Future<String?> Function() getAccessToken,
    void Function()? onUnauthorized,
    bool enableLogging = true,
  }) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        sendTimeout: ApiConstants.sendTimeout,
        headers: {
          ApiConstants.contentTypeHeader: ApiConstants.contentTypeJson,
          ApiConstants.acceptHeader: ApiConstants.acceptJson,
        },
      ),
    );

    dio.interceptors.addAll([
      AuthInterceptor(getAccessToken: getAccessToken, logger: logger),
      if (enableLogging) LoggingInterceptor(logger: logger),
      ErrorInterceptor(onUnauthorized: onUnauthorized),
    ]);

    return dio;
  }

  Future<ApiResponse<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic json)? fromJson,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse(response.data, fromJson);
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  Future<ApiResponse<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic json)? fromJson,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse(response.data, fromJson);
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  Future<ApiResponse<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic json)? fromJson,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse(response.data, fromJson);
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  Future<ApiResponse<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic json)? fromJson,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse(response.data, fromJson);
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  Future<ApiResponse<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic json)? fromJson,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.delete<Map<String, dynamic>>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return _parseResponse(response.data, fromJson);
    } on DioException catch (e) {
      throw _mapException(e);
    }
  }

  ApiResponse<T> _parseResponse<T>(
    Map<String, dynamic>? data,
    T Function(dynamic json)? fromJson,
  ) {
    if (data == null) {
      return ApiResponse<T>(data: null, success: true);
    }
    return ApiResponse.fromJson(data, fromJson);
  }

  AppException _mapException(DioException error) {
    _logger.error('ApiClient error', error: error.message);

    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout) {
      return NetworkException(
        message: error.message ?? 'Connection failed',
        statusCode: error.response?.statusCode,
      );
    }

    final statusCode = error.response?.statusCode;
    final message = _extractMessage(error.response?.data) ??
        error.message ??
        'Request failed';

    if (statusCode == 401) {
      return AuthException(message: message, statusCode: statusCode);
    }

    return ServerException(message: message, statusCode: statusCode);
  }

  String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['message'] as String?;
    }
    return null;
  }
}
