import 'package:flutter/material.dart';

import '../core/screen_utils.dart';

class AssetScaler {
  static double scaleIcon(BuildContext context, double baseSize) {
    final screenSize = ScreenUtils.getScreenSize(context);
    switch (screenSize) {
      case ScreenSize.small:
        return baseSize;
      case ScreenSize.medium:
        return baseSize * 1.2;
      case ScreenSize.large:
        return baseSize * 1.5;
      case ScreenSize.xlarge:
        return baseSize * 1.8;
    }
  }

  static Widget responsiveImage(
    BuildContext context,
    String assetPath, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
  }) {
    final screenSize = ScreenUtils.getScreenSize(context);
    double scaleFactor = 1.0;

    switch (screenSize) {
      case ScreenSize.small:
        scaleFactor = 1.0;
        break;
      case ScreenSize.medium:
        scaleFactor = 1.2;
        break;
      case ScreenSize.large:
        scaleFactor = 1.5;
        break;
      case ScreenSize.xlarge:
        scaleFactor = 1.8;
        break;
    }

    return Image.asset(
      assetPath,
      width: width != null ? width * scaleFactor : null,
      height: height != null ? height * scaleFactor : null,
      fit: fit,
    );
  }
}
