// lib/widgets/font_test_widget.dart
import 'package:flutter/material.dart';

class FontTestWidget extends StatelessWidget {
  final Map<String, List<FontVariation>> fontData;

  const FontTestWidget({super.key, required this.fontData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Font Test - Debug & Release'),
        backgroundColor: Colors.white,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: fontData.length,
        separatorBuilder: (_, __) => const Divider(thickness: 1),
        itemBuilder: (context, index) {
          final fontName = fontData.keys.elementAt(index);
          final variations = fontData[fontName]!;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fontName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey,
                ),
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: variations.map((variation) {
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
                            variation.label,
                            style: TextStyle(
                              fontFamily: fontName,
                              fontWeight: variation.weight,
                              fontStyle: variation.style,
                              fontSize: 20,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            variation.sampleText,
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
}

class FontVariation {
  final String label;
  final FontWeight weight;
  final FontStyle style;
  final String sampleText;

  FontVariation({
    required this.label,
    required this.weight,
    required this.style,
    required this.sampleText,
  });
}
