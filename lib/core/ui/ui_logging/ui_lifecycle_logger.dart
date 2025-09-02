// lib/core/ui_logging/logging/ui_lifecycle_logger.dart
import 'config/ui_logger_controller.dart';
import 'config/ui_logging_config.dart';
import 'ui_logger.dart';

mixin UiLifecycleLogger<T extends Object> {
  String get widgetName => runtimeType.toString();

  void logInitState(UiLoggingConfig config) {
    if (config.enableLifecycleLogs &&
        UiLoggerController.shouldLog('lifecycle', UiLogLevel.debug)) {
      UiLogger.logLifecycle(widgetName, 'initState()');
    }
  }

  void logDispose(UiLoggingConfig config) {
    if (config.enableLifecycleLogs &&
        UiLoggerController.shouldLog('lifecycle', UiLogLevel.debug)) {
      UiLogger.logLifecycle(widgetName, 'dispose()');
    }
  }

  void logBuild(UiLoggingConfig config) {
    if (config.enableLifecycleLogs &&
        UiLoggerController.shouldLog('lifecycle', UiLogLevel.debug)) {
      UiLogger.logLifecycle(widgetName, 'build()');
    }
  }

  void logDidChangeDependencies(UiLoggingConfig config) {
    if (config.enableLifecycleLogs &&
        UiLoggerController.shouldLog('lifecycle', UiLogLevel.debug)) {
      UiLogger.logLifecycle(widgetName, 'didChangeDependencies()');
    }
  }
}
