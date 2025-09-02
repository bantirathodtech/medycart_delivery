import 'package:flutter/material.dart';

import '../core/screen_utils.dart';

class SpacingUtils {
  static double scaleFactor(BuildContext context) {
    final screenSize = ScreenUtils.getScreenSize(context);
    switch (screenSize) {
      case ScreenSize.small:
        return 1.0;
      case ScreenSize.medium:
        return 1.2;
      case ScreenSize.large:
        return 1.5;
      case ScreenSize.xlarge:
        return 1.8;
    }
  }

  static EdgeInsets scaledPadding(
    BuildContext context, {
    double all = 0,
    double horizontal = 0,
    double vertical = 0,
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) {
    final factor = scaleFactor(context);

    if (all != 0) {
      return EdgeInsets.all(all * factor);
    }

    return EdgeInsets.only(
      left: (horizontal != 0 ? horizontal : left) * factor,
      top: (vertical != 0 ? vertical : top) * factor,
      right: (horizontal != 0 ? horizontal : right) * factor,
      bottom: (vertical != 0 ? vertical : bottom) * factor,
    );
  }

  static SizedBox scaledSpace(BuildContext context,
      {double? width, double? height}) {
    final factor = scaleFactor(context);
    return SizedBox(
      width: width != null ? width * factor : null,
      height: height != null ? height * factor : null,
    );
  }
}
