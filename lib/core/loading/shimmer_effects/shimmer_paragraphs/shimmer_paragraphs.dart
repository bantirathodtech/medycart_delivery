import 'package:flutter/material.dart';
import 'package:flutter_skeleton_ui/flutter_skeleton_ui.dart';

/// Provides paragraph-style shimmer effects for text content loading states.
/// Perfect for simulating multiple paragraphs of text.
///
/// Usage:
/// ```dart
/// ShimmerEffects.paragraphs(isLoading: true, paragraphCount: 2);
/// ```
class ShimmerParagraphs extends StatelessWidget {
  final bool isLoading;
  final int paragraphCount;
  final int linesPerParagraph;
  final Widget child;

  const ShimmerParagraphs({
    super.key,
    required this.isLoading,
    this.paragraphCount = 3,
    this.linesPerParagraph = 4,
    this.child = const Center(child: Text("Content")),
  });

  @override
  Widget build(BuildContext context) {
    return Skeleton(
      isLoading: isLoading,
      skeleton: Column(
        children: List.generate(
          paragraphCount,
          (index) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: SkeletonParagraph(
              style: SkeletonParagraphStyle(
                lines: linesPerParagraph,
                spacing: 6,
                lineStyle: SkeletonLineStyle(
                  randomLength: true,
                  height: 10,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ),
      ),
      child: child,
    );
  }
}
