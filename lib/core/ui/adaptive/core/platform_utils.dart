import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../ui/breakpoints.dart';

class PlatformUtils {
  static bool get isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
  static bool get isIOS =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
  static bool get isWeb => kIsWeb;
  static bool get isWindows =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.windows;
  static bool get isMacOS =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS;
  static bool get isLinux =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.linux;

  static void setPlatformSpecificUI() {
    if (isAndroid || isIOS) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    }
  }

  static Widget platformAdaptiveWidget({
    required Widget mobile,
    Widget? tablet,
    Widget? desktop,
    Widget? web,
    Widget? android,
    Widget? ios,
  }) {
    if (android != null && isAndroid) return android;
    if (ios != null && isIOS) return ios;
    if (web != null && isWeb) return web;

    final width =
        MediaQueryData.fromWindow(WidgetsBinding.instance.window).size.width;

    if (width >= Breakpoints.desktop && desktop != null) return desktop;
    if (width >= Breakpoints.tablet && tablet != null) return tablet;
    return mobile;
  }
}
