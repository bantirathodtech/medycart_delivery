// lib/core/ui_logging/logging/ui_navigation_logger.dart
import 'config/ui_logger_controller.dart';
import 'config/ui_logging_config.dart';
import 'ui_logger.dart';

class UiNavigationLogger {
  final UiLoggingConfig config;
  UiNavigationLogger(this.config);

  void logNavigation(String from, String to, {String? extra}) {
    if (config.enableNavigationLogs &&
        UiLoggerController.shouldLog('navigation', UiLogLevel.info)) {
      UiLogger.logNavigation(from, to, extra: extra);
    }
  }
}
