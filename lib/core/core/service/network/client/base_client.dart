// lib/core/network/base_client.dart
import 'dart:io' as io;

import 'package:dio/dio.dart';

/// Abstract base for all API clients
/// Ensures consistent method signatures across implementations
abstract class BaseClient {
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
    bool cacheFirst = false,
  });

  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  });

  Future<dynamic> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  });

  Future<dynamic> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  });

  Future<dynamic> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  });

  Future<dynamic> upload(
    String path,
    io.File file, {
    ProgressCallback? onProgress,
    Map<String, dynamic>? headers,
  });

  void addInterceptor(Interceptor interceptor);
}
