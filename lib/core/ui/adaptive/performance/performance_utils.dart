import 'package:flutter/material.dart';

import '../core/screen_utils.dart';

class PerformanceUtils {
  static int getImageQuality(BuildContext context) {
    return ScreenUtils.isMobile(context) ? 70 : 90;
  }

  static int getGridChildCount(BuildContext context) {
    return ScreenUtils.isMobile(context) ? 10 : 30;
  }

  static bool shouldUsePrecachedImages(BuildContext context) {
    return !ScreenUtils.isMobile(context);
  }
}
