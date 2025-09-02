import 'package:flutter/material.dart';
import 'package:flutter_skeleton_ui/flutter_skeleton_ui.dart';

/// A theme wrapper that provides consistent shimmer configuration
/// across the entire application with light and dark mode support.
///
/// Usage:
/// ```dart
/// ShimmerEffects.theme(child: MaterialApp(home: MyHomePage()));
/// ```
class ShimmerTheme extends StatelessWidget {
  final Widget child;
  final LinearGradient? shimmerGradient;
  final LinearGradient? darkShimmerGradient;

  const ShimmerTheme({
    super.key,
    required this.child,
    this.shimmerGradient,
    this.darkShimmerGradient,
  });

  @override
  Widget build(BuildContext context) {
    return SkeletonTheme(
      shimmerGradient: shimmerGradient ??
          const LinearGradient(
            colors: [
              Color(0xFFD8E3E7),
              Color(0xFFC8D5DA),
              Color(0xFFD8E3E7),
            ],
            stops: [0.1, 0.5, 0.9],
          ),
      darkShimmerGradient: darkShimmerGradient ??
          const LinearGradient(
            colors: [
              Color(0xFF222222),
              Color(0xFF242424),
              Color(0xFF2B2B2B),
              Color(0xFF242424),
              Color(0xFF222222),
            ],
            stops: [0.0, 0.2, 0.5, 0.8, 1],
            begin: Alignment(-2.4, -0.2),
            end: Alignment(2.4, 0.2),
            tileMode: TileMode.clamp,
          ),
      child: child,
    );
  }
}
