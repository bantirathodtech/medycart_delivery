import 'package:flutter/material.dart';

import '../core/screen_utils.dart';

class AnimationUtils {
  static Duration scaledDuration(BuildContext context, Duration baseDuration) {
    final screenSize = ScreenUtils.getScreenSize(context);
    switch (screenSize) {
      case ScreenSize.small:
        return baseDuration;
      case ScreenSize.medium:
        return baseDuration * 1.2;
      case ScreenSize.large:
        return baseDuration * 1.5;
      case ScreenSize.xlarge:
        return baseDuration * 1.8;
    }
  }

  static Curve scaledCurve(BuildContext context) {
    return ScreenUtils.isMobile(context)
        ? Curves.easeOutQuad
        : Curves.easeInOut;
  }

  static double scaledVelocity(BuildContext context, double baseVelocity) {
    return ScreenUtils.isMobile(context)
        ? baseVelocity * 0.8
        : baseVelocity * 1.2;
  }
}
