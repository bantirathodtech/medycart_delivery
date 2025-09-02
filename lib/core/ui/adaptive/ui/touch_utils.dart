import 'package:flutter/material.dart';

import '../core/screen_utils.dart';

class TouchUtils {
  static Size getMinTouchTargetSize(BuildContext context) {
    final screenSize = ScreenUtils.getScreenSize(context);
    switch (screenSize) {
      case ScreenSize.small:
        return const Size(48, 48);
      case ScreenSize.medium:
        return const Size(56, 56);
      case ScreenSize.large:
        return const Size(64, 64);
      case ScreenSize.xlarge:
        return const Size(72, 72);
    }
  }

  static Widget ensureTouchTarget(BuildContext context, Widget child) {
    final minSize = getMinTouchTargetSize(context);
    return SizedBox(
      width: minSize.width,
      height: minSize.height,
      child: Center(child: child),
    );
  }
}
