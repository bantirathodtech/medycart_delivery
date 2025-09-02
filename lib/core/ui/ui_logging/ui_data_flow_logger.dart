// lib/core/ui_logging/logging/ui_data_flow_logger.dart
import 'config/ui_logger_controller.dart';
import 'config/ui_logging_config.dart';
import 'ui_logger.dart';

class UiDataFlowLogger {
  final UiLoggingConfig config;
  UiDataFlowLogger(this.config);

  void logDataReceived(String screen, {required bool hasData}) {
    if (config.enableDataFlowLogs &&
        UiLoggerController.shouldLog('dataflow', UiLogLevel.info)) {
      if (hasData) {
        UiLogger.logDataFlow(screen, '✅ Data received successfully');
      } else {
        UiLogger.logDataFlow(screen, '⚠️ Data is NULL or empty');
      }
    }
  }

  void logDataPassed(String from, String to, {String? details}) {
    if (config.enableDataFlowLogs &&
        UiLoggerController.shouldLog('dataflow', UiLogLevel.info)) {
      UiLogger.logDataFlow('$from → $to', details ?? 'Data transferred');
    }
  }
}
