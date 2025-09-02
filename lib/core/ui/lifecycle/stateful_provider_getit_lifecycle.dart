// lib/core/lifecycle/stateful_provider_getit_lifecycle.dart
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';

import '../ui_logging/config/ui_logger_controller.dart';
import '../ui_logging/config/ui_logging_config.dart';
import '../ui_logging/ui_logger.dart';

/// Mixin for StatefulWidget with Provider, GetIt, and lifecycle management.
mixin StatefulProviderGetItLifecycleMixin<T extends StatefulWidget, P>
    on State<T> {
  String get widgetName => runtimeType.toString();

  UiLoggingConfig get loggingConfig => GetIt.I<UiLoggingConfig>();

  void onInit(BuildContext context, P provider) {
    _logLifecycle('onInit');
    // Override for initialization logic with provider and GetIt
  }

  void onDispose(BuildContext context, P provider) {
    _logLifecycle('onDispose');
    // Override for cleanup logic
  }

  void onBuild(BuildContext context, P provider) {
    _logLifecycle('onBuild');
    // Override for build-specific logic
  }

  void onDidChangeDependencies(BuildContext context, P provider) {
    _logLifecycle('onDidChangeDependencies');
    // Override for dependency-related logic
  }

  void onDidUpdateWidget(BuildContext context, T oldWidget, P provider) {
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
    final provider = Provider.of<P>(context, listen: false);
    onInit(context, provider);
    verifyLifecycle();
  }

  @override
  void dispose() {
    final provider = Provider.of<P>(context, listen: false);
    onDispose(context, provider);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<P>(context, listen: false);
    onBuild(context, provider);
    return buildWithLifecycle(context, provider);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final provider = Provider.of<P>(context, listen: false);
    onDidChangeDependencies(context, provider);
  }

  @override
  void didUpdateWidget(covariant T oldWidget) {
    super.didUpdateWidget(oldWidget);
    final provider = Provider.of<P>(context, listen: false);
    onDidUpdateWidget(context, oldWidget, provider);
  }

  Widget buildWithLifecycle(BuildContext context, P provider);
}
