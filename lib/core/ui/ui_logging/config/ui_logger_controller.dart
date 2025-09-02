// lib/core/ui_logging/config/ui_logger_controller.dart
import 'dart:collection';

enum UiLogLevel { debug, info, warn, error }

class UiLoggerController {
  static bool enableLifecycleLogs = true;
  static bool enableNavigationLogs = true;
  static bool enableInteractionLogs = true;
  static bool enableDataFlowLogs = true;

  static UiLogLevel minLevel = UiLogLevel.debug;

  // Throttle settings
  static Duration throttleDuration = Duration(milliseconds: 500);
  static final Map<String, DateTime> _lastLogTimes = HashMap();

  // Sampling settings
  static int sampleRate = 1; // log every Nth event (set >1 to reduce logs)
  static final Map<String, int> _eventCounters = HashMap();

  static bool shouldLog(String category, UiLogLevel level) {
    // 1. Check category flags
    switch (category) {
      case 'lifecycle':
        if (!enableLifecycleLogs) return false;
        break;
      case 'navigation':
        if (!enableNavigationLogs) return false;
        break;
      case 'interaction':
        if (!enableInteractionLogs) return false;
        break;
      case 'dataflow':
        if (!enableDataFlowLogs) return false;
        break;
    }

    // 2. Check log level
    if (level.index < minLevel.index) return false;

    // 3. Throttle check
    final now = DateTime.now();
    final last = _lastLogTimes[category];
    if (last != null && now.difference(last) < throttleDuration) {
      return false; // too soon, skip log
    }
    _lastLogTimes[category] = now;

    // 4. Sampling check
    _eventCounters[category] = (_eventCounters[category] ?? 0) + 1;
    if (_eventCounters[category]! % sampleRate != 0) {
      return false;
    }

    return true;
  }
}
