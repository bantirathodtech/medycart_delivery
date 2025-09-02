// lib/core/monitoring/monitoring_mixin.dart
import 'package:dio/dio.dart';

mixin MonitoringMixin on Dio {
  final List<MonitoringAdapter> _adapters = [];

  void addMonitoringAdapter(MonitoringAdapter adapter) {
    _adapters.add(adapter);
    interceptors.add(_monitoringInterceptor());
  }

  Interceptor _monitoringInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        final startTime = DateTime.now();
        options.extra['start_time'] = startTime;
        handler.next(options);
      },
      onResponse: (response, handler) {
        final duration = DateTime.now().difference(
          response.requestOptions.extra['start_time'],
        );

        for (final adapter in _adapters) {
          adapter.trackSuccess(
            path: response.requestOptions.path,
            statusCode: response.statusCode,
            duration: duration,
          );
        }
        handler.next(response);
      },
      onError: (error, handler) {
        final duration = DateTime.now().difference(
          error.requestOptions.extra['start_time'],
        );

        for (final adapter in _adapters) {
          adapter.trackError(
            path: error.requestOptions.path,
            error: error,
            duration: duration,
          );
        }
        handler.next(error);
      },
    );
  }
}

// Monitoring adapter interface
abstract class MonitoringAdapter {
  void trackSuccess({
    required String path,
    required int? statusCode,
    required Duration duration,
  });

  void trackError({
    required String path,
    required DioException error,
    required Duration duration,
  });
}

// Example Sentry implementation
// class SentryAdapter implements MonitoringAdapter {
//   @override
//   void trackSuccess({/* ... */}) {
// // Send to Sentry
// }
//
// @override
// void trackError({/* ... */}) {
// // Send to Sentry
// }
// }
//
// // Add to DioClient
// class DioClient extends Dio with AuthMixin, CacheMixin, LoggingMixin, MonitoringMixin {
// // ... existing code
// }
//
// // Usage
// dioClient.addMonitoringAdapter(SentryAdapter());
// dioClient.addMonitoringAdapter(FirebaseMonitoringAdapter());
