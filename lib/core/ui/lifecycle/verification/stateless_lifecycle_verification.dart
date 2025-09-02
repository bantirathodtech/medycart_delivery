// lib/core/lifecycle/verification/stateless_lifecycle_verification.dart
import 'package:flutter/material.dart';

import '../config/lifecycle_factory.dart';
import '../stateless_lifecycle.dart'; // Add this import

class StatelessLifecycleVerification {
  static bool verify(Widget widget) {
    if (!LifecycleFactory.isValidStatelessLifecycle(widget)) {
      debugPrint('❌ StatelessLifecycleWidget verification failed: $widget');
      return false;
    }

    final lifecycleWidget = widget as StatelessLifecycleWidget;
    // For stateless, verification happens during build
    debugPrint(
        '✅ StatelessLifecycleWidget verified: ${lifecycleWidget.widgetName}');
    return true;
  }
}
