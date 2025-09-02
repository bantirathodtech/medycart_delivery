import 'package:dio/dio.dart';

/// Configurable retry logic
class RetryPolicy {
  final int maxRetries;
  final Duration delay;

  const RetryPolicy({
    this.maxRetries = 3,
    this.delay = const Duration(seconds: 1),
  });

  bool shouldRetry(DioException error) {
    return error.type == DioExceptionType.connectionTimeout ||
        (error.response?.statusCode ?? 500) >= 500;
  }
}
