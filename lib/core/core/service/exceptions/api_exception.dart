import 'package:dio/dio.dart';

import 'exceptions.dart';

/// API response exceptions
class ApiException extends AppException {
  final dynamic data;

  ApiException({
    required String message,
    required String code,
    int? statusCode,
    this.data,
  }) : super(message: message, code: code, statusCode: statusCode);

  factory ApiException.fromDioError(DioException e) {
    return ApiException(
      message: e.response?.data['message'] ?? e.message ?? 'Network error',
      code: _codeFromError(e),
      statusCode: e.response?.statusCode,
      data: e.response?.data,
    );
  }

  static String _codeFromError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'connection_timeout';
      case DioExceptionType.badResponse:
        return 'server_error_${e.response?.statusCode}';
      default:
        return 'network_error';
    }
  }
}
