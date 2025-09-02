import 'package:flutter/material.dart';

import '../core/screen_utils.dart';

class AdaptiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double childAspectRatio;
  final double spacing;

  const AdaptiveGrid({
    super.key,
    required this.children,
    this.childAspectRatio = 1.0,
    this.spacing = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = ScreenUtils.getScreenSize(context);
    int crossAxisCount;

    switch (screenSize) {
      case ScreenSize.small:
        crossAxisCount = 1;
        break;
      case ScreenSize.medium:
        crossAxisCount = 2;
        break;
      case ScreenSize.large:
        crossAxisCount = 3;
        break;
      case ScreenSize.xlarge:
        crossAxisCount = 4;
        break;
    }

    return GridView.count(
      crossAxisCount: crossAxisCount,
      childAspectRatio: childAspectRatio,
      mainAxisSpacing: spacing,
      crossAxisSpacing: spacing,
      children: children,
    );
  }
}
