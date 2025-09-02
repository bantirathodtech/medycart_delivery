import 'package:dio/dio.dart';

abstract class MonitoringAdapter {
  void trackRequest(RequestOptions options);
  void trackSuccess(Response response);
  void trackError(DioException error);
  void trackTimeout(RequestOptions options);
}
