import 'package:equatable/equatable.dart';

class ApiResponse<T> extends Equatable {
  const ApiResponse({
    this.data,
    this.message = '',
    this.success = true,
    this.statusCode = 200,
    this.meta,
  });

  final T? data;
  final String message;
  final bool success;
  final int statusCode;
  final Map<String, dynamic>? meta;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic json)? fromJsonT,
  ) {
    return ApiResponse(
      data: fromJsonT != null && json['data'] != null
          ? fromJsonT(json['data'])
          : json['data'] as T?,
      message: json['message'] as String? ?? '',
      success: json['success'] as bool? ?? true,
      statusCode: json['statusCode'] as int? ?? 200,
      meta: json['meta'] as Map<String, dynamic>?,
    );
  }

  @override
  List<Object?> get props => [data, message, success, statusCode, meta];
}

class PaginatedResponse<T> extends Equatable {
  const PaginatedResponse({
    this.items = const [],
    this.page = 1,
    this.pageSize = 20,
    this.totalItems = 0,
    this.totalPages = 0,
    this.hasNextPage = false,
    this.hasPreviousPage = false,
  });

  final List<T> items;
  final int page;
  final int pageSize;
  final int totalItems;
  final int totalPages;
  final bool hasNextPage;
  final bool hasPreviousPage;

  @override
  List<Object?> get props =>
      [items, page, pageSize, totalItems, totalPages, hasNextPage, hasPreviousPage];
}
