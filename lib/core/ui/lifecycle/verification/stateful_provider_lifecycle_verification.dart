// lib/core/lifecycle/verification/stateful_provider_lifecycle_verification.dart
import 'package:flutter/material.dart';

import '../config/lifecycle_factory.dart';
import '../stateful_provider_lifecycle.dart';

class StatefulProviderLifecycleVerification {
  static bool verify(State state) {
    if (!LifecycleFactory.isValidStatefulProviderLifecycle(state)) {
      debugPrint(
          '❌ StatefulProviderLifecycleMixin verification failed: $state');
      return false;
    }

    final lifecycleState = state as StatefulProviderLifecycleMixin;
    lifecycleState.verifyLifecycle();

    debugPrint(
        '✅ StatefulProviderLifecycleMixin verified: ${lifecycleState.widgetName}');
    return true;
  }
}
