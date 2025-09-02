// lib/core/ui_logging/logging/ui_logger.dart
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

import 'config/ui_logger_controller.dart';

class UiLogger {
  static const _reset = '\x1B[0m';
  static const _purple = '\x1B[35m';
  static const _green = '\x1B[32m';
  static const _blue = '\x1B[34m';
  static const _yellow = '\x1B[33m';

  static void _log(String message, {String color = ''}) {
    if (kDebugMode) debugPrint('$color$message$_reset');
  }

  static void logLifecycle(String widgetName, String event) {
    if (!UiLoggerController.shouldLog('lifecycle', UiLogLevel.debug)) return;
    final time = DateFormat('HH:mm:ss.SSS').format(DateTime.now());
    _log('[$time] 🌀 LIFECYCLE → [$widgetName] $event', color: _purple);
  }

  static void logNavigation(String from, String to, {String? extra}) {
    if (!UiLoggerController.shouldLog('navigation', UiLogLevel.info)) return;
    final time = DateFormat('HH:mm:ss.SSS').format(DateTime.now());
    _log('[$time] 🚀 NAVIGATE  → $from → $to  ${extra ?? ""}', color: _green);
  }

  static void logInteraction(String widgetName, String action,
      {String? details}) {
    if (!UiLoggerController.shouldLog('interaction', UiLogLevel.debug)) return;
    final time = DateFormat('HH:mm:ss.SSS').format(DateTime.now());
    _log('[$time] 🎯 INTERACT  → [$widgetName] $action  ${details ?? ""}',
        color: _blue);
  }

  static void logDataFlow(String screen, String message) {
    if (!UiLoggerController.shouldLog('dataflow', UiLogLevel.info)) return;
    final time = DateFormat('HH:mm:ss.SSS').format(DateTime.now());
    _log('[$time] 📦 DATAFLOW → [$screen] $message', color: _yellow);
  }
}
