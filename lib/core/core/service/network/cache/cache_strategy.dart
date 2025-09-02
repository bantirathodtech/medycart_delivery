/// Abstract cache interface
/// Supports multiple implementations (Hive, SharedPreferences, Memory)
abstract class CacheStrategy {
  Future<dynamic> get(String key);

  Future<void> set(String key, dynamic value);

  Future<void> delete(String key);

  Future<void> clear();
}
