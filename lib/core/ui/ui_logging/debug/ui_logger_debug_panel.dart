// lib/core/ui_logging/debug/ui_logger_debug_panel.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../config/ui_logger_controller.dart';

class UiLoggerDebugPanel extends StatefulWidget {
  const UiLoggerDebugPanel({Key? key}) : super(key: key);

  @override
  State<UiLoggerDebugPanel> createState() => _UiLoggerDebugPanelState();
}

class _UiLoggerDebugPanelState extends State<UiLoggerDebugPanel> {
  @override
  Widget build(BuildContext context) {
    if (kReleaseMode) {
      return const SizedBox.shrink();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('UI Logger Debug Panel')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSwitch(
            'Lifecycle Logs',
            UiLoggerController.enableLifecycleLogs,
            (v) => setState(() => UiLoggerController.enableLifecycleLogs = v),
          ),
          _buildSwitch(
            'Navigation Logs',
            UiLoggerController.enableNavigationLogs,
            (v) => setState(() => UiLoggerController.enableNavigationLogs = v),
          ),
          _buildSwitch(
            'Interaction Logs',
            UiLoggerController.enableInteractionLogs,
            (v) => setState(() => UiLoggerController.enableInteractionLogs = v),
          ),
          _buildSwitch(
            'DataFlow Logs',
            UiLoggerController.enableDataFlowLogs,
            (v) => setState(() => UiLoggerController.enableDataFlowLogs = v),
          ),
          const Divider(),
          const Text('Log Level',
              style: TextStyle(fontWeight: FontWeight.bold)),
          DropdownButton<UiLogLevel>(
            value: UiLoggerController.minLevel,
            items: UiLogLevel.values
                .map(
                  (level) => DropdownMenuItem(
                    value: level,
                    child: Text(level.toString().split('.').last.toUpperCase()),
                  ),
                )
                .toList(),
            onChanged: (level) {
              if (level != null) {
                setState(() => UiLoggerController.minLevel = level);
              }
            },
          ),
          const Divider(),
          const Text('Throttle Duration (ms)',
              style: TextStyle(fontWeight: FontWeight.bold)),
          Slider(
            value:
                UiLoggerController.throttleDuration.inMilliseconds.toDouble(),
            min: 0,
            max: 3000,
            divisions: 30,
            label: "${UiLoggerController.throttleDuration.inMilliseconds} ms",
            onChanged: (v) {
              setState(() {
                UiLoggerController.throttleDuration =
                    Duration(milliseconds: v.toInt());
              });
            },
          ),
          const Divider(),
          const Text('Sample Rate (log every Nth event)',
              style: TextStyle(fontWeight: FontWeight.bold)),
          Slider(
            value: UiLoggerController.sampleRate.toDouble(),
            min: 1,
            max: 10,
            divisions: 9,
            label: "Every ${UiLoggerController.sampleRate}th",
            onChanged: (v) {
              setState(() {
                UiLoggerController.sampleRate = v.toInt();
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSwitch(String title, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      title: Text(title),
      value: value,
      onChanged: onChanged,
    );
  }
}
