import 'package:flutter/material.dart';

import 'core/platform_utils.dart';
import 'core/screen_utils.dart';
import 'ui/adaptive_text_scaler.dart';

class AppTheme {
  static ThemeData getTheme(BuildContext context) {
    final isDark = MediaQuery.of(context).platformBrightness == Brightness.dark;
    final screenSize = ScreenUtils.getScreenSize(context);

    return ThemeData(
      brightness: isDark ? Brightness.dark : Brightness.light,
      primarySwatch: Colors.blue,
      textTheme: _getTextTheme(context, isDark),
      platform:
          PlatformUtils.isIOS ? TargetPlatform.iOS : TargetPlatform.android,
      visualDensity: screenSize == ScreenSize.small
          ? VisualDensity.compact
          : VisualDensity.standard,
    );
  }

  static TextTheme _getTextTheme(BuildContext context, bool isDark) {
    final baseTextTheme = isDark
        ? Typography.material2021().white
        : Typography.material2021().black;

    return baseTextTheme.copyWith(
      bodyLarge: TextStyle(fontSize: AdaptiveTextScaler.scale(context, 16)),
      bodyMedium: TextStyle(fontSize: AdaptiveTextScaler.scale(context, 14)),
      titleLarge: TextStyle(fontSize: AdaptiveTextScaler.scale(context, 22)),
      titleMedium: TextStyle(fontSize: AdaptiveTextScaler.scale(context, 18)),
      headlineSmall: TextStyle(fontSize: AdaptiveTextScaler.scale(context, 24)),
      headlineMedium:
          TextStyle(fontSize: AdaptiveTextScaler.scale(context, 28)),
      headlineLarge: TextStyle(fontSize: AdaptiveTextScaler.scale(context, 32)),
    );
  }
}
