// lib/core/network/cache/hive_cache.dart
import 'package:hive/hive.dart';

import '../models/cache_item.dart';
import 'cache_strategy.dart';

/// Hive-based cache implementation
/// Features:
/// - Type-safe storage
/// - TTL (Time-to-Live) support
/// - Efficient binary storage
class HiveCache implements CacheStrategy {
  final Box<dynamic> box;
  final Duration ttl;

  HiveCache(this.box, {Duration? ttl}) : ttl = ttl ?? const Duration(hours: 1);

  @override
  Future<dynamic> get(String key) async {
    final cached = box.get(key);
    if (cached == null) return null;

    final item = CacheItem.fromJson(cached);
    if (DateTime.now().isAfter(item.timestamp.add(ttl))) {
      await delete(key);
      return null;
    }

    return item.data;
  }

  @override
  Future<void> set(String key, dynamic value) async {
    final item = CacheItem(
      data: value,
      timestamp: DateTime.now(),
    );
    await box.put(key, item.toJson());
  }

  @override
  Future<void> delete(String key) async {
    await box.delete(key);
  }

  @override
  Future<void> clear() async {
    await box.clear();
  }
}
