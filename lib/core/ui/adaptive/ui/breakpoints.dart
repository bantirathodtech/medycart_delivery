import 'package:flutter/material.dart';

class Breakpoints {
  static const double mobile = 600;
  static const double tablet = 900;
  static const double desktop = 1200;

  static T responsiveValue<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
    T? xlarge,
  }) {
    final width = MediaQuery.of(context).size.width;

    if (width >= Breakpoints.desktop && xlarge != null) return xlarge;
    if (width >= Breakpoints.tablet && desktop != null) return desktop;
    if (width >= Breakpoints.mobile && tablet != null) return tablet;
    return mobile;
  }
}
