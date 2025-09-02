import 'package:flutter/material.dart';
import 'package:flutter_skeleton_ui/flutter_skeleton_ui.dart';

/// Custom list view shimmer with ListTile skeletons.
/// Provides more detailed list item loading states.
///
/// Usage:
/// ```dart
/// ShimmerEffects.listviewCustom(isLoading: true, itemCount: 3);
/// ```
class ShimmerListViewCustom extends StatelessWidget {
  final int itemCount;
  final bool isLoading;
  final Widget child;

  const ShimmerListViewCustom({
    super.key,
    this.itemCount = 5,
    required this.isLoading,
    this.child = const Center(child: Text("Content")),
  });

  @override
  Widget build(BuildContext context) {
    return Skeleton(
      isLoading: isLoading,
      skeleton: ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: itemCount,
        itemBuilder: (context, index) => const ListTile(
          leading: SkeletonAvatar(style: SkeletonAvatarStyle()),
          title: SkeletonLine(style: SkeletonLineStyle()),
          subtitle: SkeletonLine(style: SkeletonLineStyle()),
        ),
      ),
      child: child,
    );
  }
}
