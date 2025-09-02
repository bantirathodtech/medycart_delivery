// lib/core/lifecycle/verification/stateful_lifecycle_verification.dart
import 'package:flutter/material.dart';

import '../config/lifecycle_factory.dart';
import '../stateful_lifecycle.dart';

class StatefulLifecycleVerification {
  static bool verify(State state) {
    if (!LifecycleFactory.isValidStatefulLifecycle(state)) {
      debugPrint('❌ StatefulLifecycleMixin verification failed: $state');
      return false;
    }

    final lifecycleState = state as StatefulLifecycleMixin;
    lifecycleState.verifyLifecycle();

    debugPrint(
        '✅ StatefulLifecycleMixin verified: ${lifecycleState.widgetName}');
    return true;
  }
}
