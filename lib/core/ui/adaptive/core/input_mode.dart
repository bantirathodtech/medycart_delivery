import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:medycart_delivery/core/ui/adaptive/core/screen_utils.dart';

enum InputMode { touch, mouse, keyboard, stylus }

class InputDetector {
  static InputMode detectInputMode(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final platform = Theme.of(context).platform;

    // For web, we can check pointer type
    if (kIsWeb) {
      // This would need to be implemented with JS interop in real usage
      // For demo purposes, we'll assume mouse for desktop web
      return ScreenUtils.isDesktop(context) ? InputMode.mouse : InputMode.touch;
    }

    // For mobile platforms, assume touch
    if (platform == TargetPlatform.android || platform == TargetPlatform.iOS) {
      return InputMode.touch;
    }

    // For desktop platforms, assume mouse
    return InputMode.mouse;
  }

  static bool isMouseInput(BuildContext context) =>
      detectInputMode(context) == InputMode.mouse;

  static bool isTouchInput(BuildContext context) =>
      detectInputMode(context) == InputMode.touch;
}
