import 'dart:io';

import 'package:dio/dio.dart';

import '../../exceptions/api_exception.dart';
import '../cache/cache_strategy.dart';
import 'base_client.dart';

/*
/ Main Dio client handling all HTTP requests
/ Features:
/ - Automatic retries
/ - File uploads
/ - Cache integration
*/
class DioClient implements BaseClient {
  final Dio _dio;
  final CacheStrategy cache;
  final List<Interceptor> interceptors;

  DioClient({
    required String baseUrl,
    required this.cache,
    required this.interceptors,
  }) : _dio = Dio(BaseOptions(baseUrl: baseUrl)) {
    _dio.interceptors.addAll(interceptors);
  }

  @override
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
    bool cacheFirst = false,
  }) async {
    final cacheKey = '$path${query ?? ''}';
    if (cacheFirst) {
      final cached = await cache.get(cacheKey);
      if (cached != null) return cached;
    }

    try {
      final response = await _dio.get(
        path,
        queryParameters: query,
        options: headers != null ? Options(headers: headers) : null,
      );
      await cache.set(cacheKey, response.data);
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: query,
        options: headers != null ? Options(headers: headers) : null,
      );
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<dynamic> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: query,
        options: headers != null ? Options(headers: headers) : null,
      );
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<dynamic> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.patch(
        path,
        data: data,
        queryParameters: query,
        options: headers != null ? Options(headers: headers) : null,
      );
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<dynamic> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: query,
        options: headers != null ? Options(headers: headers) : null,
      );
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<dynamic> upload(
    String path,
    File file, {
    ProgressCallback? onProgress,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(file.path),
      });
      final response = await _dio.post(
        path,
        data: formData,
        onSendProgress: onProgress,
        options: headers != null ? Options(headers: headers) : null,
      );
      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  void addInterceptor(Interceptor interceptor) {
    _dio.interceptors.add(interceptor);
  }
}
