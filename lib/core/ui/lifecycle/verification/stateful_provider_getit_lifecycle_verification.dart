// lib/core/lifecycle/verification/stateful_provider_getit_lifecycle_verification.dart
import 'package:flutter/material.dart';

import '../config/lifecycle_factory.dart';
import '../stateful_provider_getit_lifecycle.dart';

class StatefulProviderGetItLifecycleVerification {
  static bool verify(State state) {
    if (!LifecycleFactory.isValidStatefulProviderGetItLifecycle(state)) {
      debugPrint(
          '❌ StatefulProviderGetItLifecycleMixin verification failed: $state');
      return false;
    }

    final lifecycleState = state as StatefulProviderGetItLifecycleMixin;
    lifecycleState.verifyLifecycle();

    debugPrint(
        '✅ StatefulProviderGetItLifecycleMixin verified: ${lifecycleState.widgetName}');
    return true;
  }
}
