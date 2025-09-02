import 'package:dio/dio.dart';

import '../cache/cache_strategy.dart';

/// Implements cache-first strategy for GET requests
class CacheInterceptor extends Interceptor {
  final CacheStrategy _cache;

  CacheInterceptor(this._cache);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.method == 'GET') {
      final cached = await _cache.get(options.path);
      if (cached != null) {
        return handler.resolve(
          Response(
            requestOptions: options,
            data: cached,
            statusCode: 200,
          ),
        );
      }
    }
    handler.next(options);
  }
}
