import 'package:dio/dio.dart';
import 'package:sentry/sentry.dart';

import '../monitoring_adapter.dart';

class SentryAdapter implements MonitoringAdapter {
  final Hub _sentryHub;

  SentryAdapter(Hub sentryHub) : _sentryHub = sentryHub;

  @override
  void trackRequest(RequestOptions options) {
    _sentryHub.addBreadcrumb(Breadcrumb(
      message: 'API Request: ${options.method} ${options.path}',
      category: 'http',
      data: {
        'url': options.uri.toString(),
        'method': options.method,
        'headers': options.headers,
      },
      level: SentryLevel.info,
    ));
  }

  @override
  void trackSuccess(Response response) {
    _sentryHub.addBreadcrumb(Breadcrumb(
      message: 'API Success: ${response.statusCode}',
      category: 'http',
      data: {
        'url': response.requestOptions.uri.toString(),
        'statusCode': response.statusCode,
        'duration': response.requestOptions.extra['duration'],
      },
      level: SentryLevel.info,
    ));
  }

  @override
  void trackError(DioException error) {
    _sentryHub.captureException(
      error,
      stackTrace: error.stackTrace,
      hint: Hint.withMap({
        'request': {
          'method': error.requestOptions.method,
          'url': error.requestOptions.uri.toString(),
          'headers': error.requestOptions.headers,
        },
        'response': error.response?.data,
      }),
    );
  }

  @override
  void trackTimeout(RequestOptions options) {
    _sentryHub.captureMessage(
      'API Timeout: ${options.method} ${options.path}',
      level: SentryLevel.warning,
    );
  }
}
