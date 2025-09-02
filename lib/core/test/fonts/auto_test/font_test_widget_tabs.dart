// lib/widgets/font_test_widget_tabs.dart
import 'package:flutter/material.dart';

import 'font_manifest_util.dart';

class FontTestWidgetTabs extends StatelessWidget {
  final Map<String, List<DiscoveredFont>> fontData;

  const FontTestWidgetTabs({super.key, required this.fontData});

  @override
  Widget build(BuildContext context) {
    final fontFamilies = fontData.keys.toList();

    return DefaultTabController(
      length: fontFamilies.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Font Test with Tabs & Grid'),
          centerTitle: true,
          backgroundColor: Colors.white,
          bottom: TabBar(
            isScrollable: true,
            tabs: fontFamilies.map((family) => Tab(text: family)).toList(),
          ),
        ),
        body: TabBarView(
          children: fontFamilies.map((family) {
            final fonts = fontData[family]!;

            // Avoid duplicate styles by using a Map keyed by style+weight+italic
            final uniqueStyles = <String, DiscoveredFont>{};
            for (var font in fonts) {
              final key = '${font.style}_${font.weight}_${font.filename}';
              uniqueStyles[key] = font;
            }
            final stylesList = uniqueStyles.values.toList();

            return Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                itemCount: stylesList.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final font = stylesList[index];
                  final styleName = _weightLabel(font.weight, font.style);

                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade400),
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                          offset: const Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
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
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'The quick brown fox',
                          style: TextStyle(
                            fontFamily: font.family,
                            fontWeight: _weightFromValue(font.weight),
                            fontStyle: font.style == 'italic'
                                ? FontStyle.italic
                                : FontStyle.normal,
                            fontSize: 16,
                            color: Colors.grey.shade700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          font.filename.split('/').last,
                          style:
                              const TextStyle(fontSize: 10, color: Colors.grey),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  String _weightLabel(int weight, String fontStyle) {
    final baseLabel = switch (weight) {
      300 => 'Light',
      400 => 'Regular',
      500 => 'Medium',
      700 => 'Bold',
      _ => 'Unknown',
    };

    return fontStyle == 'italic' ? '$baseLabel Italic' : baseLabel;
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
