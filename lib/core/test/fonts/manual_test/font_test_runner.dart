// lib/app/font_test_runner.dart
import 'package:flutter/material.dart';

import 'font_test_widget.dart';
import 'font_verifier.dart';

class FontTestRunner extends StatefulWidget {
  const FontTestRunner({super.key});

  @override
  State<FontTestRunner> createState() => _FontTestRunnerState();
}

class _FontTestRunnerState extends State<FontTestRunner> {
  // Map of font families → list of font file names
  final Map<String, List<String>> fontFilesMap = {
    'Roboto': [
      'roboto/Roboto-Regular.ttf',
      'roboto/Roboto-Bold.ttf',
      'roboto/Roboto-Italic.ttf',
      'roboto/Roboto-Light.ttf',
      'roboto/Roboto-Medium.ttf',
    ],
    'OpenSans': [
      'open_sans/OpenSans-Light.ttf',
      'open_sans/OpenSans-Regular.ttf',
      'open_sans/OpenSans-Medium.ttf',
      'open_sans/OpenSans-Bold.ttf',
      'open_sans/OpenSans-Italic.ttf',
    ],
    'Lato': [
      'lato/Lato-Light.ttf',
      'lato/Lato-Regular.ttf',
      //'lato/Lato-Medium.ttf', // commented in pubspec
      'lato/Lato-Bold.ttf',
      'lato/Lato-Italic.ttf',
    ],
  };

  @override
  void initState() {
    super.initState();
    // Verify fonts in log
    for (var files in fontFilesMap.values) {
      FontVerifier.verifyFonts(files);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, List<FontVariation>> fontData = {
      'Roboto': [
        FontVariation(
            label: 'Regular',
            weight: FontWeight.w400,
            style: FontStyle.normal,
            sampleText: 'The quick brown fox'),
        FontVariation(
            label: 'Bold',
            weight: FontWeight.bold,
            style: FontStyle.normal,
            sampleText: 'The quick brown fox'),
        FontVariation(
            label: 'Italic',
            weight: FontWeight.w400,
            style: FontStyle.italic,
            sampleText: 'The quick brown fox'),
        FontVariation(
            label: 'Light',
            weight: FontWeight.w300,
            style: FontStyle.normal,
            sampleText: 'The quick brown fox'),
        FontVariation(
            label: 'Medium',
            weight: FontWeight.w500,
            style: FontStyle.normal,
            sampleText: 'The quick brown fox'),
      ],
      'OpenSans': [
        FontVariation(
            label: 'Light',
            weight: FontWeight.w300,
            style: FontStyle.normal,
            sampleText: 'The quick brown fox'),
        FontVariation(
            label: 'Regular',
            weight: FontWeight.w400,
            style: FontStyle.normal,
            sampleText: 'The quick brown fox'),
        FontVariation(
            label: 'Medium',
            weight: FontWeight.w500,
            style: FontStyle.normal,
            sampleText: 'The quick brown fox'),
        FontVariation(
            label: 'Bold',
            weight: FontWeight.w700,
            style: FontStyle.normal,
            sampleText: 'The quick brown fox'),
        FontVariation(
            label: 'Italic',
            weight: FontWeight.w400,
            style: FontStyle.italic,
            sampleText: 'The quick brown fox'),
      ],
      'Lato': [
        FontVariation(
            label: 'Light',
            weight: FontWeight.w300,
            style: FontStyle.normal,
            sampleText: 'The quick brown fox'),
        FontVariation(
            label: 'Regular',
            weight: FontWeight.w400,
            style: FontStyle.normal,
            sampleText: 'The quick brown fox'),
        //FontVariation(label: 'Medium', weight: FontWeight.w500, style: FontStyle.normal, sampleText: 'The quick brown fox'),
        FontVariation(
            label: 'Bold',
            weight: FontWeight.w700,
            style: FontStyle.normal,
            sampleText: 'The quick brown fox'),
        FontVariation(
            label: 'Italic',
            weight: FontWeight.w400,
            style: FontStyle.italic,
            sampleText: 'The quick brown fox'),
      ],
    };

    return FontTestWidget(fontData: fontData);
  }
}
