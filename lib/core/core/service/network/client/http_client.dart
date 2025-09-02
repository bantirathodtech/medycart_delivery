// lib/core/network/http_client.dart
import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;

import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:universal_io/io.dart';

import '../../exceptions/api_exception.dart';
import '../../exceptions/network_exception.dart';
import '../cache/cache_strategy.dart';
import 'base_client.dart';

/// Minimalist HTTP client implementation
/// Features:
/// - No external dependencies (uses package:http)
/// - Basic CRUD operations
/// - Lightweight alternative to Dio
class HttpClient implements BaseClient {
  final String baseUrl;
  final CacheStrategy? cache;
  final Duration timeout;

  HttpClient({
    required this.baseUrl,
    this.cache,
    this.timeout = const Duration(seconds: 15),
  });

  @override
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
    bool cacheFirst = false,
  }) async {
    final uri = _buildUri(path, query);
    final cacheKey = uri.toString();

    if (cacheFirst && cache != null) {
      final cached = await cache!.get(cacheKey);
      if (cached != null) return cached;
    }

    try {
      final response = await http
          .get(
            uri,
            headers: headers?.cast<String, String>(),
          )
          .timeout(timeout);

      return _handleResponse(response, cacheKey: cacheKey);
    } on SocketException {
      throw NetworkException.noInternet();
    } on TimeoutException {
      throw ApiException(
        message: 'Request timed out',
        code: 'timeout',
        statusCode: 408,
      );
    } catch (e) {
      throw ApiException(
        message: 'Network error',
        code: 'network_error',
        statusCode: 500,
      );
    }
  }

  @override
  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    final uri = _buildUri(path, query);

    try {
      final response = await http
          .post(
            uri,
            body: data,
            headers: headers?.cast<String, String>(),
          )
          .timeout(timeout);

      return _handleResponse(response);
    } on SocketException {
      throw NetworkException.noInternet();
    } catch (e) {
      throw ApiException(
        message: 'Network error',
        code: 'network_error',
        statusCode: 500,
      );
    }
  }

  @override
  Future<dynamic> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    final uri = _buildUri(path, query);

    try {
      final response = await http
          .put(
            uri,
            body: data,
            headers: headers?.cast<String, String>(),
          )
          .timeout(timeout);

      return _handleResponse(response);
    } on SocketException {
      throw NetworkException.noInternet();
    } catch (e) {
      throw ApiException(
        message: 'Network error',
        code: 'network_error',
        statusCode: 500,
      );
    }
  }

  @override
  Future<dynamic> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    final uri = _buildUri(path, query);

    try {
      final response = await http
          .patch(
            uri,
            body: data,
            headers: headers?.cast<String, String>(),
          )
          .timeout(timeout);

      return _handleResponse(response);
    } on SocketException {
      throw NetworkException.noInternet();
    } catch (e) {
      throw ApiException(
        message: 'Network error',
        code: 'network_error',
        statusCode: 500,
      );
    }
  }

  @override
  Future<dynamic> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    final uri = _buildUri(path, query);

    try {
      final response = await http
          .delete(
            uri,
            body: data,
            headers: headers?.cast<String, String>(),
          )
          .timeout(timeout);

      return _handleResponse(response);
    } on SocketException {
      throw NetworkException.noInternet();
    } catch (e) {
      throw ApiException(
        message: 'Network error',
        code: 'network_error',
        statusCode: 500,
      );
    }
  }

  @override
  Future<dynamic> upload(
    String path,
    io.File file, {
    ProgressCallback? onProgress,
    Map<String, dynamic>? headers,
  }) async {
    final uri = _buildUri(path, null);
    final length = await file.length();

    try {
      final request = http.MultipartRequest('POST', uri);
      request.headers.addAll(headers?.cast<String, String>() ?? {});
      request.files.add(http.MultipartFile(
        'file',
        file.openRead(),
        length,
        filename: file.path.split('/').last,
      ));

      final stream = request.send();
      final response =
          await http.Response.fromStream(await stream.timeout(timeout));

      return _handleResponse(response);
    } on SocketException {
      throw NetworkException.noInternet();
    } catch (e) {
      throw ApiException(
        message: 'Network error',
        code: 'network_error',
        statusCode: 500,
      );
    }
  }

  Uri _buildUri(String path, Map<String, dynamic>? query) {
    return Uri.parse('$baseUrl$path').replace(
      queryParameters: query?.map((k, v) => MapEntry(k, v.toString())),
    );
  }

  dynamic _handleResponse(http.Response response, {String? cacheKey}) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      final data = _parseResponse(response);
      if (cacheKey != null && cache != null) {
        cache!.set(cacheKey, data);
      }
      return data;
    } else {
      throw ApiException(
        message: 'HTTP ${response.statusCode}',
        code: 'http_error',
        statusCode: response.statusCode,
        data: _parseResponse(response),
      );
    }
  }

  dynamic _parseResponse(http.Response response) {
    try {
      return jsonDecode(response.body);
    } catch (_) {
      return response.body;
    }
  }

  @override
  void addInterceptor(Interceptor interceptor) {
    // TODO: implement addInterceptor
  }
}
