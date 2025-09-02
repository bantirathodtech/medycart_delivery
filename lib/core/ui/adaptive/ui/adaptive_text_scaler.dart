import 'package:flutter/material.dart';

import '../core/screen_utils.dart';

class AdaptiveTextScaler {
  static double _getScaleFactor(BuildContext context) {
    final screenSize = ScreenUtils.getScreenSize(context);
    switch (screenSize) {
      case ScreenSize.small:
        return 0.9;
      case ScreenSize.medium:
        return 1.0;
      case ScreenSize.large:
        return 1.1;
      case ScreenSize.xlarge:
        return 1.2;
    }
  }

  static double scale(BuildContext context, double baseSize) {
    return baseSize * _getScaleFactor(context);
  }

  static TextStyle responsiveTextStyle(
    BuildContext context, {
    required double fontSize,
    FontWeight fontWeight = FontWeight.normal,
    Color color = Colors.black,
    String fontFamily = 'Roboto',
  }) {
    return TextStyle(
      fontSize: scale(context, fontSize),
      fontWeight: fontWeight,
      color: color,
      fontFamily: fontFamily,
    );
  }
}
