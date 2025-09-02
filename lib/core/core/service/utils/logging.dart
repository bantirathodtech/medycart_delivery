// lib/core/utils/logging.dart
import 'package:intl/intl.dart';
import 'package:universal_io/io.dart' as io;

/// Enhanced logging utility
/// Features:
/// - Platform-aware output
/// - Colored logs (where supported)
/// - Log levels
/// - Timestamps
class Logging {
  static const debugLevel = 0;
  static const infoLevel = 1;
  static const warningLevel = 2;
  static const errorLevel = 3;

  static int _logLevel = debugLevel;
  static bool _colorsEnabled = true;

  static void configure({int? level, bool? colors}) {
    _logLevel = level ?? _logLevel;
    _colorsEnabled = colors ?? io.stdout.supportsAnsiEscapes;
  }

  static void debug(String message, [String tag = 'DEBUG']) {
    if (_logLevel <= debugLevel) {
      _log(message, tag, _colorsEnabled ? '\x1B[36m' : ''); // Cyan
    }
  }

  static void info(String message, [String tag = 'INFO']) {
    if (_logLevel <= infoLevel) {
      _log(message, tag, _colorsEnabled ? '\x1B[32m' : ''); // Green
    }
  }

  static void warning(String message, [String tag = 'WARNING']) {
    if (_logLevel <= warningLevel) {
      _log(message, tag, _colorsEnabled ? '\x1B[33m' : ''); // Yellow
    }
  }

  static void error(String message, [String tag = 'ERROR']) {
    if (_logLevel <= errorLevel) {
      _log(message, tag, _colorsEnabled ? '\x1B[31m' : ''); // Red
    }
  }

  static void _log(String message, String tag, String color) {
    final time = DateFormat('HH:mm:ss.SSS').format(DateTime.now());
    final reset = _colorsEnabled ? '\x1B[0m' : '';

    io.stdout.writeln('$color[$time][$tag]$reset $message');
  }
}
