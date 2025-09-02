// lib/core/network/mixins/cache_mixin.dart
import 'package:dio/dio.dart';

import '../cache/cache_strategy.dart';

mixin CacheMixin on Dio {
  CacheStrategy? _cache;

  void configureCache(CacheStrategy cache) {
    _cache = cache;
    interceptors.add(_cacheInterceptor());
  }

  Interceptor _cacheInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        if (options.method == 'GET' && _cache != null) {
          final cached = await _cache!.get(options.path);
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
      },
      onResponse: (response, handler) async {
        if (response.requestOptions.method == 'GET' && _cache != null) {
          await _cache!.set(response.requestOptions.path, response.data);
        }
        handler.next(response);
      },
    );
  }
}
