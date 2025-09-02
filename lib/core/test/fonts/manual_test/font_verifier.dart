// lib/utils/font_verifier.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class FontVerifier {
  static Future<void> verifyFonts(List<String> fontFiles) async {
    try {
      final manifest = await rootBundle.loadString('AssetManifest.json');
      debugPrint('=== FONT VERIFICATION START ===');
      debugPrint(
          'Fonts directory found: ${manifest.contains('assets/fonts/')}');

      for (final font in fontFiles) {
        try {
          final data = await rootBundle.load('assets/fonts/$font');
          debugPrint('$font ✅ loaded (${data.lengthInBytes} bytes)');
        } catch (e) {
          debugPrint('$font ❌ NOT FOUND - $e');
        }
      }
      debugPrint('=== FONT VERIFICATION END ===');
    } catch (e) {
      debugPrint('Error reading AssetManifest.json: $e');
    }
  }
}
