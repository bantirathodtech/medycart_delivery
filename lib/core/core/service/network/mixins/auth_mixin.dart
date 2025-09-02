// lib/core/network/mixins/auth_mixin.dart
import 'package:dio/dio.dart';

mixin AuthMixin on Dio {
  String? _token;
  Future<String?> Function()? _tokenRefresher;

  void configureAuth({
    required String? initialToken,
    required Future<String?> Function() tokenRefresher,
  }) {
    _token = initialToken;
    _tokenRefresher = tokenRefresher;
    interceptors.add(_authInterceptor());
  }

  Interceptor _authInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        if (_token != null) {
          options.headers['Authorization'] = 'Bearer $_token';
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401 && _tokenRefresher != null) {
          try {
            _token = await _tokenRefresher!();
            if (_token != null) {
              error.requestOptions.headers['Authorization'] = 'Bearer $_token';
              final response = await fetch(error.requestOptions);
              return handler.resolve(response);
            }
          } catch (_) {}
        }
        handler.next(error);
      },
    );
  }
}
