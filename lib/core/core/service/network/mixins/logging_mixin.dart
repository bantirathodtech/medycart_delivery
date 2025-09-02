// lib/core/network/mixins/logging_mixin.dart
import 'package:dio/dio.dart';

import '../interceptors/logging_interceptor.dart';

mixin LoggingMixin on Dio {
  void enableLogging() {
    interceptors.add(LoggingInterceptor());
  }
}
