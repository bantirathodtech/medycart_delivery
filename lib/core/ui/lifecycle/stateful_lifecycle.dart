// lib/core/lifecycle/stateful_lifecycle.dart
import 'package:flutter/material.dart';

import '../ui_logging/config/ui_logger_controller.dart';
import '../ui_logging/config/ui_logging_config.dart';
import '../ui_logging/ui_logger.dart';

/// Mixin for StatefulWidget lifecycle management with logging.
mixin StatefulLifecycleMixin<T extends StatefulWidget> on State<T> {
  String get widgetName => runtimeType.toString();

  UiLoggingConfig get loggingConfig => UiLoggingConfig();

  void onInit(BuildContext context) {
    _logLifecycle('onInit');
    // Override for initialization logic
  }

  void onDispose(BuildContext context) {
    _logLifecycle('onDispose');
    // Override for cleanup logic
  }

  void onBuild(BuildContext context) {
    _logLifecycle('onBuild');
    // Override for build-specific logic
  }

  void onDidChangeDependencies(BuildContext context) {
    _logLifecycle('onDidChangeDependencies');
    // Override for dependency-related logic
  }

  void onDidUpdateWidget(BuildContext context, T oldWidget) {
    _logLifecycle('onDidUpdateWidget');
    // Override for widget updates
  }

  void verifyLifecycle() {
    _logLifecycle('verifyLifecycle');
    // Add custom verification logic if needed
  }

  void _logLifecycle(String lifecycleMethod) {
    if (loggingConfig.enableLifecycleLogs &&
        UiLoggerController.shouldLog('lifecycle', UiLogLevel.debug)) {
      UiLogger.logLifecycle(widgetName, lifecycleMethod);
    }
  }

  @override
  void initState() {
    super.initState();
    onInit(context);
    verifyLifecycle();
  }

  @override
  void dispose() {
    onDispose(context);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    onBuild(context);
    return buildWithLifecycle(context);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    onDidChangeDependencies(context);
  }

  @override
  void didUpdateWidget(covariant T oldWidget) {
    super.didUpdateWidget(oldWidget);
    onDidUpdateWidget(context, oldWidget);
  }

  Widget buildWithLifecycle(BuildContext context);
}
