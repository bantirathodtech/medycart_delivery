import 'package:flutter/material.dart';

class OrientationUtils {
  static bool isPortrait(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.portrait;

  static bool isLandscape(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.landscape;

  static T orientationValue<T>(
    BuildContext context, {
    required T portrait,
    required T landscape,
  }) {
    return isPortrait(context) ? portrait : landscape;
  }

  static EdgeInsets paddingBasedOnOrientation(
    BuildContext context, {
    required EdgeInsets portrait,
    required EdgeInsets landscape,
  }) {
    return isPortrait(context) ? portrait : landscape;
  }
}
