// lib/core/network/cache/shared_prefs_cache.dart
import 'package:shared_preferences/shared_preferences.dart';

import 'cache_strategy.dart';

/// SharedPreferences cache implementation
/// Features:
/// - Simple key-value storage
/// - Works on all platforms
/// - No TTL (use for persistent storage)
class SharedPrefsCache implements CacheStrategy {
  final SharedPreferences _prefs;

  SharedPrefsCache(this._prefs);

  @override
  Future<dynamic> get(String key) async {
    return _prefs.getString(key);
  }

  @override
  Future<void> set(String key, dynamic value) async {
    if (value is String) {
      await _prefs.setString(key, value);
    } else {
      throw ArgumentError('SharedPrefsCache only supports String values');
    }
  }

  @override
  Future<void> delete(String key) async {
    await _prefs.remove(key);
  }

  @override
  Future<void> clear() async {
    await _prefs.clear();
  }
}
