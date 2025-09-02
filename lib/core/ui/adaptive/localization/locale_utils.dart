import 'package:flutter/material.dart';

class LocaleUtils {
  static double getTextScaleFactor(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final platformTextScale = mediaQuery.textScaleFactor;
    final userTextScale = mediaQuery.textScaler.scale(1.0);

    // Constrain between reasonable values
    return platformTextScale.clamp(0.8, 1.5) * userTextScale.clamp(0.8, 1.5);
  }

  static bool isRTL(BuildContext context) {
    return Directionality.of(context) == TextDirection.rtl;
  }

  static EdgeInsets mirrorPadding(BuildContext context, EdgeInsets padding) {
    return isRTL(context)
        ? padding.copyWith(left: padding.right, right: padding.left)
        : padding;
  }
}
