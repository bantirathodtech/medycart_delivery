import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/screen_utils.dart';

class SystemIntegration {
  static void setSystemUIOverlay(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    SystemChrome.setSystemUIOverlayStyle(
      brightness == Brightness.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
    );

    if (ScreenUtils.isDesktop(context)) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    } else {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    }
  }

  static void setPreferredOrientations(BuildContext context) {
    final orientations = ScreenUtils.isTablet(context)
        ? [
            DeviceOrientation.portraitUp,
            DeviceOrientation.portraitDown,
            DeviceOrientation.landscapeLeft,
            DeviceOrientation.landscapeRight,
          ]
        : [
            DeviceOrientation.portraitUp,
            DeviceOrientation.portraitDown,
          ];

    SystemChrome.setPreferredOrientations(orientations);
  }
}
