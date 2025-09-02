// lib/core/lifecycle/stateless_lifecycle.dart
import 'package:flutter/material.dart';

import '../ui_logging/config/ui_logger_controller.dart';
import '../ui_logging/config/ui_logging_config.dart';
import '../ui_logging/ui_logger.dart';

/// Base class for StatelessWidget with lifecycle management and logging.
abstract class StatelessLifecycleWidget extends StatelessWidget {
  const StatelessLifecycleWidget({super.key});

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
  Widget build(BuildContext context) {
    onInit(context);
    onBuild(context);
    verifyLifecycle();

    // For stateless widgets, we can't use mounted, so we use a different approach
    // We'll call dispose when the widget is built, but this should be used carefully
    WidgetsBinding.instance.addPostFrameCallback((_) {
      onDispose(context);
    });

    return buildWithLifecycle(context);
  }

  Widget buildWithLifecycle(BuildContext context);
}
