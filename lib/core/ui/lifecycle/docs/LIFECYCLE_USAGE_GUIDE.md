# Flutter Lifecycle Management System - Usage Guide

## Overview

This system provides structured lifecycle management for different types of Flutter widgets with
built-in logging capabilities.

## Available Lifecycle Types

### 1. StatefulLifecycleMixin

For regular StatefulWidgets with basic lifecycle management.

### 2. StatelessLifecycleWidget

Base class for StatelessWidgets with lifecycle hooks.

### 3. StatefulProviderLifecycleMixin

For StatefulWidgets using Provider for state management.

### 4. StatefulProviderGetItLifecycleMixin

For StatefulWidgets using both Provider and GetIt.

## Setup

### 1. Add Dependencies

```yaml
dependencies:
  provider: ^6.0.5
  get_it: ^7.6.4
  flutter:
    sdk: flutter
2. Initialize Configuration
dart
void main() {
  // Register GetIt dependencies
  GetIt.I.registerSingleton<UiLoggingConfig>(UiLoggingConfig());
  LifecycleConfig.registerWithGetIt();
  
  runApp(MyApp());
}
Usage Examples
Basic Stateful Widget with Lifecycle
dart
class MyStatefulScreen extends StatefulWidget {
  const MyStatefulScreen({super.key});

  @override
  State<MyStatefulScreen> createState() => _MyStatefulScreenState();
}

class _MyStatefulScreenState extends State<MyStatefulScreen> 
    with StatefulLifecycleMixin<MyStatefulScreen> {
  
  @override
  void onInit(BuildContext context) {
    // Initialize your state here
    print('Widget initialized');
  }

  @override
  void onDispose(BuildContext context) {
    // Clean up resources
    print('Widget disposed');
  }

  @override
  Widget buildWithLifecycle(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateful Lifecycle')),
      body: const Center(child: Text('Hello World')),
    );
  }
}
Stateless Widget with Lifecycle
dart
class MyStatelessScreen extends StatelessLifecycleWidget {
  const MyStatelessScreen({super.key});

  @override
  void onInit(BuildContext context) {
    print('Stateless widget initialized');
  }

  @override
  Widget buildWithLifecycle(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateless Lifecycle')),
      body: const Center(child: Text('Hello World')),
    );
  }
}
Provider + Lifecycle
dart
class MyProviderScreen extends StatefulWidget {
  const MyProviderScreen({super.key});

  @override
  State<MyProviderScreen> createState() => _MyProviderScreenState();
}

class _MyProviderScreenState extends State<MyProviderScreen> 
    with StatefulProviderLifecycleMixin<MyProviderScreen, MyProvider> {
  
  @override
  void onInit(BuildContext context, MyProvider provider) {
    provider.fetchData();
  }

  @override
  Widget buildWithLifecycle(BuildContext context, MyProvider provider) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provider Lifecycle')),
      body: Center(
        child: Text('Data: ${provider.data}'),
      ),
    );
  }
}
Provider + GetIt + Lifecycle
dart
class MyProviderGetItScreen extends StatefulWidget {
  const MyProviderGetItScreen({super.key});

  @override
  State<MyProviderGetItScreen> createState() => _MyProviderGetItScreenState();
}

class _MyProviderGetItScreenState extends State<MyProviderGetItScreen> 
    with StatefulProviderGetItLifecycleMixin<MyProviderGetItScreen, MyProvider> {
  
  @override
  void onInit(BuildContext context, MyProvider provider) {
    final config = GetIt.I<UiLoggingConfig>();
    print('Using GetIt config: ${config.enableLifecycleLogs}');
    provider.fetchData();
  }

  @override
  Widget buildWithLifecycle(BuildContext context, MyProvider provider) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provider + GetIt Lifecycle')),
      body: Center(
        child: Text('Data: ${provider.data}'),
      ),
    );
  }
}
Lifecycle Methods Available
Common Methods (all types)
onInit(BuildContext context) - Called when widget initializes

onDispose(BuildContext context) - Called when widget disposes

onBuild(BuildContext context) - Called during build

verifyLifecycle() - Custom verification logic

Stateful-only Methods
onDidChangeDependencies(BuildContext context) - Dependency changes

onDidUpdateWidget(BuildContext context, T oldWidget) - Widget updates

Provider Methods (include provider parameter)
All methods include the provider instance as a parameter.

Logging Configuration
Enable/Disable Logs
dart
// In your app initialization
UiLoggerController.enableLifecycleLogs = true;
UiLoggerController.enableNavigationLogs = true;
UiLoggerController.enableInteractionLogs = true;
UiLoggerController.enableDataFlowLogs = true;
Log Levels
dart
UiLoggerController.minLevel = UiLogLevel.debug; // debug, info, warn, error
Debug Panel
Access the debug panel to configure logging at runtime:

dart
Navigator.push(context, MaterialPageRoute(
  builder: (context) => const UiLoggerDebugPanel(),
));
Verification System
Each screen is automatically verified against its lifecycle type:

dart
// Manual verification (optional)
StatefulLifecycleVerification.verify(yourState);
StatelessLifecycleVerification.verify(yourWidget);
Best Practices
Choose the right mixin based on your state management approach

Override only needed methods - don't override all if not necessary

Use verifyLifecycle() for custom validation logic

Keep lifecycle methods focused - avoid complex business logic

Use proper imports - ensure all required files are imported