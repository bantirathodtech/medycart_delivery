// lib/core/config/config_loader.dart
import 'dart:io';

import 'package:yaml/yaml.dart';

class ApiConfig {
  final String baseUrl;
  final Duration timeout;
  final bool loggingEnabled;
  final String logLevel;

  ApiConfig({
    required this.baseUrl,
    required this.timeout,
    required this.loggingEnabled,
    required this.logLevel,
  });

  factory ApiConfig.fromYaml(String yamlString) {
    final doc = loadYaml(yamlString);
    return ApiConfig(
      baseUrl: doc['base_url'],
      timeout: Duration(milliseconds: doc['timeout']),
      loggingEnabled: doc['logging']['enabled'],
      logLevel: doc['logging']['level'],
    );
  }

  static Future<ApiConfig> load() async {
    final file = File('config/api_config.yaml');
    final contents = await file.readAsString();
    return ApiConfig.fromYaml(contents);
  }
}

// Usage in client initialization
// final config = await ApiConfig.load();
// final dioClient = DioClient(
//     baseUrl: config.baseUrl,
//     cache: HiveCache(await Hive.openBox('cache')),
//     enableLogs: config.loggingEnabled,
// );
