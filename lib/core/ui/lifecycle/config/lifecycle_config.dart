// lib/core/lifecycle/lifecycle_config.dart
import 'package:get_it/get_it.dart';

class LifecycleConfig {
  final bool enableStatefulLifecycle;
  final bool enableStatelessLifecycle;
  final bool enableStatefulProviderLifecycle;
  final bool enableStatefulProviderGetItLifecycle;

  const LifecycleConfig({
    this.enableStatefulLifecycle = true,
    this.enableStatelessLifecycle = true,
    this.enableStatefulProviderLifecycle = true,
    this.enableStatefulProviderGetItLifecycle = true,
  });

  // Register with GetIt
  static void registerWithGetIt({LifecycleConfig? config}) {
    GetIt.I
        .registerSingleton<LifecycleConfig>(config ?? const LifecycleConfig());
  }

  // Factory to get instance from GetIt
  factory LifecycleConfig.fromGetIt() => GetIt.I<LifecycleConfig>();
}
