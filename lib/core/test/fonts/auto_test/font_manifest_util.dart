// lib/utils/font_manifest_util.dart
import 'dart:async';

import 'package:flutter/services.dart';

class DiscoveredFont {
  final String family;
  final String filename; // full path relative to assets/
  final String style;
  final int weight;

  DiscoveredFont({
    required this.family,
    required this.filename,
    this.style = 'normal',
    this.weight = 400,
  });
}

class FontManifestUtil {
  static Future<Map<String, List<DiscoveredFont>>> scanFontAssets() async {
    final fontMap = <String, List<DiscoveredFont>>{};

    final manifestStr = await rootBundle.loadString('AssetManifest.json');

    // This regex will now match files inside subdirectories under assets/fonts/
    final pattern = RegExp(r'assets/fonts/.+?\.ttf', caseSensitive: false);

    for (final match in pattern.allMatches(manifestStr)) {
      final filename = match.group(0)!; // full asset path
      final fileNameOnly = filename.split('/').last; // Lato-Bold.ttf

      final nameWithoutExt = fileNameOnly.replaceAll('.ttf', '');
      final splitName = nameWithoutExt.split('-'); // e.g. [Lato, Bold]

      final family = splitName.first;
      final stylePart =
          splitName.length > 1 ? splitName[1].toLowerCase() : 'regular';

      int weight = 400;
      if (stylePart.contains('bold')) {
        weight = 700;
      } else if (stylePart.contains('light'))
        weight = 300;
      else if (stylePart.contains('medium'))
        weight = 500;
      else if (stylePart.contains('italic')) weight = 400;

      fontMap.putIfAbsent(family, () => []);
      fontMap[family]!.add(
        DiscoveredFont(
          family: family,
          filename: filename,
          style: stylePart.contains('italic') ? 'italic' : 'normal',
          weight: weight,
        ),
      );
    }

    return fontMap;
  }
}
