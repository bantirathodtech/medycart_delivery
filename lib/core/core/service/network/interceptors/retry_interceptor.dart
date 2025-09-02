// lib/core/network/interceptors/retry_interceptor.dart
import 'dart:math' as math;

import 'package:dio/dio.dart';

/// Configurable retry logic with exponential backoff
/// Features:
/// - Status code based retries
/// - Exponential backoff
/// - Max retry limits
class RetryInterceptor extends Interceptor {
  final RetryPolicy _policy;

  RetryInterceptor({RetryPolicy? policy})
      : _policy = policy ?? const RetryPolicy();

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (_policy.shouldRetry(err)) {
      await Future.delayed(
          _policy.getDelay(err.requestOptions.extra['retry_count'] ?? 0));

      try {
        // Update retry count
        err.requestOptions.extra['retry_count'] =
            (err.requestOptions.extra['retry_count'] ?? 0) + 1;

        final response = await _policy.retryRequest(err.requestOptions);
        handler.resolve(response);
      } catch (e) {
        handler.next(err);
      }
    } else {
      handler.next(err);
    }
  }
}

/// Retry policy configuration
class RetryPolicy {
  final int maxRetries;
  final Duration baseDelay;
  final Set<int> retryStatusCodes;

  const RetryPolicy({
    this.maxRetries = 3,
    this.baseDelay = const Duration(seconds: 1),
    this.retryStatusCodes = const {500, 502, 503, 504},
  });

  bool shouldRetry(DioException error) {
    final retryCount = error.requestOptions.extra['retry_count'] ?? 0;
    return retryCount < maxRetries &&
        (retryStatusCodes.contains(error.response?.statusCode) ||
            error.type == DioExceptionType.connectionTimeout);
  }

  Duration getDelay(int retryCount) {
    // Calculate exponential backoff ensuring we stay within int range
    final exponent = math.min(retryCount, 31); // Prevent overflow
    final multiplier = math.pow(2, exponent).toInt();
    final milliseconds = baseDelay.inMilliseconds * multiplier;

    return Duration(
      milliseconds: milliseconds,
    );
  }

  Future<Response> retryRequest(RequestOptions options) async {
    return Dio().fetch(options);
  }
}
