import 'package:flutter/material.dart';

import '../core/screen_utils.dart';
import '../ui/spacing_utils.dart';

extension AdaptiveExtensions on BuildContext {
  // Safe area handling
  EdgeInsets get safeAreaPadding => MediaQuery.of(this).padding;

  // Keyboard visibility
  bool get isKeyboardVisible => MediaQuery.of(this).viewInsets.bottom > 0;

  // Dynamic spacing system
  double get smallSpacing => SpacingUtils.scaleFactor(this) * 8;
  double get mediumSpacing => SpacingUtils.scaleFactor(this) * 16;
  double get largeSpacing => SpacingUtils.scaleFactor(this) * 24;
  double get xlargeSpacing => SpacingUtils.scaleFactor(this) * 32;

  // Screen size shortcuts
  bool get isSmallScreen => ScreenUtils.getScreenSize(this) == ScreenSize.small;
  bool get isMediumScreen =>
      ScreenUtils.getScreenSize(this) == ScreenSize.medium;
  bool get isLargeScreen => ScreenUtils.getScreenSize(this) == ScreenSize.large;
  bool get isXLargeScreen =>
      ScreenUtils.getScreenSize(this) == ScreenSize.xlarge;

  // Animation duration scaling
  Duration scaledDuration(Duration baseDuration) {
    final screenSize = ScreenUtils.getScreenSize(this);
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
}
