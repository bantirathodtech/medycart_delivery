// lib/core/network/interceptors/auth_interceptor.dart
import 'package:dio/dio.dart';

/// Automatically injects auth tokens into requests
/// Handles:
/// - Token refresh
/// - Auth header injection
/// - Token expiration
class AuthInterceptor extends Interceptor {
  final Future<String?> Function() getToken;
  final Future<String?> Function()? refreshToken;

  AuthInterceptor(
    this.getToken, {
    this.refreshToken,
  });

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Handle token refresh logic here if needed
    if (err.response?.statusCode == 401 && refreshToken != null) {
      try {
        final newToken = await refreshToken!();
        if (newToken != null) {
          // Update the request with new token
          err.requestOptions.headers['Authorization'] = 'Bearer $newToken';
          // Create new request with updated token
          final response = await Dio().fetch(err.requestOptions);
          return handler.resolve(response);
        }
      } catch (e) {
        handler.next(err);
      }
    }
    handler.next(err);
  }
}
