import 'package:flutter/material.dart';
import 'package:flutter_skeleton_ui/flutter_skeleton_ui.dart';

/// Default list view shimmer effect with simple skeleton items.
/// Ideal for basic list loading states.
///
/// Usage:
/// ```dart
/// ShimmerEffects.listviewDefault(isLoading: true, itemCount: 5);
/// ```
class ShimmerListViewDefault extends StatelessWidget {
  final int itemCount;
  final bool isLoading;
  final Widget child;

  const ShimmerListViewDefault({
    super.key,
    this.itemCount = 5,
    required this.isLoading,
    this.child = const Center(child: Text("Content")),
  });

  @override
  Widget build(BuildContext context) {
    return Skeleton(
      isLoading: isLoading,
      skeleton: SkeletonListView(
        itemCount: itemCount,
      ),
      child: child,
    );
  }
}
