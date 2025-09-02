import 'package:dio/dio.dart';

import '../../exceptions/api_exception.dart';

/// Standardizes error responses
class ErrorInterceptor extends Interceptor {
  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) {
    final error = ApiException.fromDioError(err);
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: error,
        response: err.response,
      ),
    );
  }
}
