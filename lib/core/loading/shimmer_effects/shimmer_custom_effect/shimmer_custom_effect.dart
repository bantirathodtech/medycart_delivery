import 'package:flutter/material.dart';
import 'package:flutter_skeleton_ui/flutter_skeleton_ui.dart';

/// Customizable shimmer effect with gradient control.
/// Allows for brand-specific or themed shimmer effects.
///
/// Usage:
/// ```dart
/// ShimmerEffects.customEffect(
///   isLoading: true,
///   customGradient: LinearGradient(colors: [Colors.purple, Colors.pink]),
/// );
/// ```
class ShimmerCustomEffect extends StatelessWidget {
  final bool isLoading;
  final LinearGradient? customGradient;
  final Widget child;

  const ShimmerCustomEffect({
    super.key,
    required this.isLoading,
    this.customGradient,
    this.child = const Center(
      child: CircleAvatar(
        radius: 50,
        backgroundColor: Colors.blue,
        child: Icon(Icons.person, size: 40, color: Colors.white),
      ),
    ),
  });

  @override
  Widget build(BuildContext context) {
    return Skeleton(
      isLoading: isLoading,
      skeleton: SkeletonTheme(
        shimmerGradient: customGradient ??
            const LinearGradient(
              colors: [
                Colors.blueAccent,
                Colors.lightBlueAccent,
                Colors.blueAccent,
              ],
              stops: [0.1, 0.5, 0.9],
            ),
        child: const SkeletonAvatar(
          style: SkeletonAvatarStyle(
            width: 100,
            height: 100,
            shape: BoxShape.circle,
          ),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }
}
