// lib/widgets/font_test_widget_auto.dart
import 'package:flutter/material.dart';

import 'font_manifest_util.dart';

class FontTestWidgetAuto extends StatelessWidget {
  final Map<String, List<DiscoveredFont>> fontData;

  const FontTestWidgetAuto({super.key, required this.fontData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Auto Font Test'), backgroundColor: Colors.black),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: fontData.length,
        separatorBuilder: (_, __) => const Divider(thickness: 1),
        itemBuilder: (ctx, index) {
          final family = fontData.keys.elementAt(index);
          final fonts = fontData[family]!;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(family,
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey)),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: fonts.map((font) {
                    final styleName = font.style == 'italic'
                        ? (font.weight == 400 ? 'Italic' : 'Bold Italic')
                        : _weightLabel(font.weight);

                    return Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Column(
                        children: [
                          Text(
                            styleName,
                            style: TextStyle(
                              fontFamily: font.family,
                              fontWeight: _weightFromValue(font.weight),
                              fontStyle: font.style == 'italic'
                                  ? FontStyle.italic
                                  : FontStyle.normal,
                              fontSize: 20,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            font.filename,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _weightLabel(int weight) {
    switch (weight) {
      case 300:
        return 'Light';
      case 400:
        return 'Regular';
      case 500:
        return 'Medium';
      case 700:
        return 'Bold';
      default:
        return 'Unknown';
    }
  }

  FontWeight _weightFromValue(int value) {
    switch (value) {
      case 100:
        return FontWeight.w100;
      case 200:
        return FontWeight.w200;
      case 300:
        return FontWeight.w300;
      case 400:
        return FontWeight.w400;
      case 500:
        return FontWeight.w500;
      case 600:
        return FontWeight.w600;
      case 700:
        return FontWeight.w700;
      case 800:
        return FontWeight.w800;
      case 900:
        return FontWeight.w900;
      default:
        return FontWeight.normal;
    }
  }
}
