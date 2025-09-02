// lib/core/ui_logging/logging/ui_interaction_logger.dart
import 'config/ui_logger_controller.dart';
import 'config/ui_logging_config.dart';
import 'ui_logger.dart';

class UiInteractionLogger {
  final UiLoggingConfig config;
  UiInteractionLogger(this.config);

  void logTap(String widgetName, {String? details}) {
    if (config.enableInteractionLogs &&
        UiLoggerController.shouldLog('interaction', UiLogLevel.debug)) {
      UiLogger.logInteraction(widgetName, 'Tap', details: details);
    }
  }

  void logClick(String widgetName, {String? details}) {
    if (config.enableInteractionLogs &&
        UiLoggerController.shouldLog('interaction', UiLogLevel.debug)) {
      UiLogger.logInteraction(widgetName, 'Click', details: details);
    }
  }
}
