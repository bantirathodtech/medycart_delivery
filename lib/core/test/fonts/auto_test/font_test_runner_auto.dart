// lib/app/font_test_runner_auto.dart
import 'package:flutter/material.dart';

import 'font_manifest_util.dart';
import 'font_test_widget_tabs.dart';

class FontTestRunnerAuto extends StatefulWidget {
  const FontTestRunnerAuto({super.key});

  @override
  State<FontTestRunnerAuto> createState() => _FontTestRunnerAutoState();
}

class _FontTestRunnerAutoState extends State<FontTestRunnerAuto> {
  Map<String, List<DiscoveredFont>> fontData = {};

  @override
  void initState() {
    super.initState();
    _scanFonts();
  }

  Future<void> _scanFonts() async {
    final data = await FontManifestUtil.scanFontAssets();
    setState(() => fontData = data);
  }

  @override
  Widget build(BuildContext context) {
    if (fontData.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return FontTestWidgetTabs(fontData: fontData);
  }
}
