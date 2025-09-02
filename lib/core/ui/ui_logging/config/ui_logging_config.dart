// lib/core/ui_logging/config/ui_logging_config.dart
class UiLoggingConfig {
  final bool enableLifecycleLogs;
  final bool enableNavigationLogs;
  final bool enableInteractionLogs;
  final bool enableDataFlowLogs;

  const UiLoggingConfig({
    this.enableLifecycleLogs = true,
    this.enableNavigationLogs = true,
    this.enableInteractionLogs = true,
    this.enableDataFlowLogs = true,
  });
}
