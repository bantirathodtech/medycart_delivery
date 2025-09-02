// lib/core/network/models/cache_item.dart
import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class CacheItem {
  @HiveField(0)
  final dynamic data;

  @HiveField(1)
  final DateTime timestamp;

  @HiveField(2)
  final String? etag;

  @HiveField(3)
  final Duration? ttl;

  CacheItem({
    required this.data,
    DateTime? timestamp,
    this.etag,
    this.ttl,
  }) : timestamp = timestamp ?? DateTime.now();

  factory CacheItem.fromJson(Map<String, dynamic> json) {
    return CacheItem(
      data: json['data'],
      timestamp: DateTime.parse(json['timestamp']),
      etag: json['etag'],
      ttl: json['ttl'] != null ? Duration(seconds: json['ttl']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data,
      'timestamp': timestamp.toIso8601String(),
      'etag': etag,
      'ttl': ttl?.inSeconds,
    };
  }

  bool get isExpired {
    return ttl != null && DateTime.now().isAfter(timestamp.add(ttl!));
  }
}
