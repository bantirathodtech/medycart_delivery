/*##
*
*
2
. Usage Example File (lifecycle_usage_example.dart)**

// lib/features/examples/lifecycle_usage_example.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:get_it/get_it.dart';

import '../../core/lifecycle/stateful_lifecycle.dart';
import '../../core/lifecycle/stateless_lifecycle.dart';
import '../../core/lifecycle/stateful_provider_lifecycle.dart';
import '../../core/lifecycle/stateful_provider_getit_lifecycle.dart';
import '../../core/ui_logging/debug/ui_logger_debug_panel.dart';

// Example Provider class
class ExampleProvider with ChangeNotifier {
String _data = 'Initial Data';

String get data => _data;

void fetchData() {
_data = 'Fetched Data at ${DateTime.now()}';
notifyListeners();
}

void updateData(String newData) {
_data = newData;
notifyListeners();
}
}

// 1. Basic Stateful Widget Example
class BasicStatefulExample extends StatefulWidget {
const BasicStatefulExample({super.key});

@override
State<BasicStatefulExample> createState() => _BasicStatefulExampleState();
}

class _BasicStatefulExampleState extends State<BasicStatefulExample>
with StatefulLifecycleMixin<BasicStatefulExample> {

int _counter = 0;

@override
void onInit(BuildContext context) {
print('BasicStatefulExample initialized');
// Initialize your state here
}

@override
void onDispose(BuildContext context) {
print('BasicStatefulExample disposed');
// Clean up resources
}

@override
void onDidChangeDependencies(BuildContext context) {
print('Dependencies changed');
}

@override
Widget buildWithLifecycle(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('Basic Stateful Lifecycle'),
actions: [
IconButton(
icon: const Icon(Icons.settings),
onPressed: () {
Navigator.push(context, MaterialPageRoute(
builder: (context) => const UiLoggerDebugPanel(),
));
},
),
],
),
body: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
const Text('Basic Stateful Lifecycle Example'),
Text('Counter: $_counter', style: const TextStyle(fontSize: 24)),
ElevatedButton(
onPressed: () {
setState(() => _counter++);
},
child: const Text('Increment'),
),
],
),
),
);
}
}

// 2. Stateless Widget Example
class StatelessExample extends StatelessLifecycleWidget {
const StatelessExample({super.key});

@override
void onInit(BuildContext context) {
print('StatelessExample initialized');
}

@override
void onDispose(BuildContext context) {
print('StatelessExample disposed');
}

@override
Widget buildWithLifecycle(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Stateless Lifecycle')),
body: const Center(
child: Text('Stateless Widget with Lifecycle Hooks'),
),
);
}
}

// 3. Provider Example
class ProviderExample extends StatefulWidget {
const ProviderExample({super.key});

@override
State<ProviderExample> createState() => _ProviderExampleState();
}

class _ProviderExampleState extends State<ProviderExample>
with StatefulProviderLifecycleMixin<ProviderExample, ExampleProvider> {

@override
void onInit(BuildContext context, ExampleProvider provider) {
print('ProviderExample initialized with provider');
provider.fetchData();
}

@override
Widget buildWithLifecycle(BuildContext context, ExampleProvider provider) {
return Scaffold(
appBar: AppBar(title: const Text('Provider Lifecycle')),
body: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text('Provider Data: ${provider.data}'),
ElevatedButton(
onPressed: () => provider.fetchData(),
child: const Text('Refresh Data'),
),
],
),
),
);
}
}

// 4. Provider + GetIt Example
class ProviderGetItExample extends StatefulWidget {
const ProviderGetItExample({super.key});

@override
State<ProviderGetItExample> createState() => _ProviderGetItExampleState();
}

class _ProviderGetItExampleState extends State<ProviderGetItExample>
with StatefulProviderGetItLifecycleMixin<ProviderGetItExample, ExampleProvider> {

@override
void onInit(BuildContext context, ExampleProvider provider) {
print('ProviderGetItExample initialized');
final config = GetIt.I<UiLoggingConfig>();
print('Logging config: ${config.enableLifecycleLogs}');
provider.fetchData();
}

@override
Widget buildWithLifecycle(BuildContext context, ExampleProvider provider) {
return Scaffold(
appBar: AppBar(title: const Text('Provider + GetIt Lifecycle')),
body: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text('Data: ${provider.data}'),
ElevatedButton(
onPressed: () => provider.updateData('Manual Update at ${DateTime.now()}'),
child: const Text('Update Data'),
),
],
),
),
);
}
}

// Main Example Screen with Navigation
class LifecycleExamplesScreen extends StatelessWidget {
const LifecycleExamplesScreen({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Lifecycle Examples')),
body: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
ElevatedButton(
onPressed: () => Navigator.push(context, MaterialPageRoute(
builder: (context) => const BasicStatefulExample(),
)),
child: const Text('Basic Stateful Example'),
),
ElevatedButton(
onPressed: () => Navigator.push(context, MaterialPageRoute(
builder: (context) => const StatelessExample(),
)),
child: const Text('Stateless Example'),
),
ElevatedButton(
onPressed: () => Navigator.push(context, MaterialPageRoute(
builder: (context) => ChangeNotifierProvider(
create: (context) => ExampleProvider(),
child: const ProviderExample(),
),
)),
child: const Text('Provider Example'),
),
ElevatedButton(
onPressed: () => Navigator.push(context, MaterialPageRoute(
builder: (context) => ChangeNotifierProvider(
create: (context) => ExampleProvider(),
child: const ProviderGetItExample(),
),
)),
child: const Text('Provider + GetIt Example'),
),
ElevatedButton(
onPressed: () => Navigator.push(context, MaterialPageRoute(
builder: (context) => const UiLoggerDebugPanel(),
)),
child: const Text('Open Debug Panel'),
),
],
),
),
);
}
}*/

// Usage in main.dart
/*
void main() {
  // Initialize GetIt
  GetIt.I.registerSingleton<UiLoggingConfig>(UiLoggingConfig(
    enableLifecycleLogs: true,
    enableNavigationLogs: true,
    enableInteractionLogs: true,
    enableDataFlowLogs: true,
  ));

  LifecycleConfig.registerWithGetIt();

  runApp(
    ChangeNotifierProvider(
      create: (context) => ExampleProvider(),
      child: MaterialApp(
        home: const LifecycleExamplesScreen(),
        routes: {
          '/basic': (context) => const BasicStatefulExample(),
          '/stateless': (context) => const StatelessExample(),
          '/provider': (context) => ChangeNotifierProvider(
                create: (context) => ExampleProvider(),
                child: const ProviderExample(),
              ),
          '/provider-getit': (context) => ChangeNotifierProvider(
                create: (context) => ExampleProvider(),
                child: const ProviderGetItExample(),
              ),
        },
      ),
    ),
  );
}
*/
