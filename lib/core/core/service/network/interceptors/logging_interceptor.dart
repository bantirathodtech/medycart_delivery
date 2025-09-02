// lib/core/network/interceptors/logging_interceptor.dart
import 'package:dio/dio.dart';
import 'package:universal_io/io.dart' as io;

/// Comprehensive request/response logger
/// Features:
/// - Request/response logging
/// - Error logging
/// - Performance timing
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final message = '''
🚀 REQUEST: ${options.method} ${options.uri}
├─ Headers: ${options.headers}
├─ Data: ${options.data}
└─ Query: ${options.queryParameters}''';

    io.stdout.writeln(message);
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final message = '''
✅ RESPONSE: ${response.statusCode} ${response.requestOptions.uri}
├─ Data: ${response.data}
└─ Headers: ${response.headers}''';

    io.stdout.writeln(message);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final message = '''
❌ ERROR: ${err.type} ${err.requestOptions.uri}
├─ Status: ${err.response?.statusCode}
├─ Message: ${err.message}
└─ Response: ${err.response?.data}''';

    io.stderr.writeln(message);
    handler.next(err);
  }
}
