// lib/core/network/cache/memory_cache.dart
import 'cache_strategy.dart';

/// In-memory cache implementation
/// Features:
/// - Fast access
/// - Automatic expiration
/// - No persistence
class MemoryCache implements CacheStrategy {
  final Map<String, dynamic> _cache = {};
  final Duration _ttl;

  MemoryCache({Duration? ttl}) : _ttl = ttl ?? const Duration(minutes: 10);

  @override
  Future<dynamic> get(String key) async {
    return _cache[key];
  }

  @override
  Future<void> set(String key, dynamic value) async {
    _cache[key] = value;
    if (_ttl.inMilliseconds > 0) {
      Future.delayed(_ttl, () => _cache.remove(key));
    }
  }

  @override
  Future<void> delete(String key) async {
    _cache.remove(key);
  }

  @override
  Future<void> clear() async {
    _cache.clear();
  }
}
