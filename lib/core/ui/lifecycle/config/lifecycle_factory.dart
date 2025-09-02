// lib/core/lifecycle/lifecycle_factory.dart
import 'package:flutter/material.dart';

import '../stateful_lifecycle.dart';
import '../stateful_provider_getit_lifecycle.dart';
import '../stateful_provider_lifecycle.dart';
import '../stateless_lifecycle.dart';

/// Factory to provide lifecycle mixins and utilities.
class LifecycleFactory {
  /// Validates if a state uses StatefulLifecycleMixin
  static bool isValidStatefulLifecycle(State state) {
    return state is StatefulLifecycleMixin;
  }

  /// Validates if a widget uses StatelessLifecycleWidget
  static bool isValidStatelessLifecycle(Widget widget) {
    return widget is StatelessLifecycleWidget;
  }

  /// Validates if a state uses StatefulProviderLifecycleMixin
  static bool isValidStatefulProviderLifecycle(State state) {
    return state is StatefulProviderLifecycleMixin;
  }

  /// Validates if a state uses StatefulProviderGetItLifecycleMixin
  static bool isValidStatefulProviderGetItLifecycle(State state) {
    return state is StatefulProviderGetItLifecycleMixin;
  }

  /// Creates a wrapper for stateless lifecycle
  static StatelessLifecycleWidget createStatelessWrapper({
    Key? key,
    required Widget Function(BuildContext) builder,
    required String widgetName,
  }) {
    return _StatelessLifecycleWrapper(
      key: key,
      builder: builder,
      widgetName: widgetName,
    );
  }
}

// Helper wrapper class for stateless lifecycle
class _StatelessLifecycleWrapper extends StatelessLifecycleWidget {
  final Widget Function(BuildContext) _builder;
  final String _widgetName;

  const _StatelessLifecycleWrapper({
    super.key,
    required Widget Function(BuildContext) builder,
    required String widgetName,
  })  : _builder = builder,
        _widgetName = widgetName;

  @override
  String get widgetName => _widgetName;

  @override
  Widget buildWithLifecycle(BuildContext context) {
    return _builder(context);
  }
}
