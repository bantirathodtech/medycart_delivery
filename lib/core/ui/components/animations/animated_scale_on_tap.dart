// lib/shared/components/animated_scale_on_tap.dart
import 'package:flutter/material.dart';

class AnimatedScaleOnTap extends StatefulWidget {
  final VoidCallback onTap;
  final Widget child;

  const AnimatedScaleOnTap({
    super.key,
    required this.onTap,
    required this.child,
  });

  @override
  _AnimatedScaleOnTapState createState() => _AnimatedScaleOnTapState();
}

class _AnimatedScaleOnTapState extends State<AnimatedScaleOnTap>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isProcessingTap = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    // AppLogger.logDebug(
    //   'Initialized AnimatedScaleOnTap',
    //   tag: 'AnimatedScaleOnTap',
    // );
  }

  @override
  void dispose() {
    _controller.dispose();
    // AppLogger.logDebug(
    //   'Disposed AnimatedScaleOnTap',
    //   tag: 'AnimatedScaleOnTap',
    // );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        if (!_isProcessingTap) {
          // AppLogger.logDebug(
          //   'TapDown detected in AnimatedScaleOnTap',
          //   tag: 'AnimatedScaleOnTap',
          // );
          _controller.forward();
        }
      },
      onTapUp: (_) {
        if (!_isProcessingTap) {
          _isProcessingTap = true;
          _controller.reverse();
          widget.onTap();
          // AppLogger.logDebug(
          //   'TapUp triggered onTap callback',
          //   tag: 'AnimatedScaleOnTap',
          // );
          Future.delayed(const Duration(milliseconds: 500), () {
            _isProcessingTap = false;
          });
        }
      },
      onTapCancel: () {
        _controller.reverse();
        // AppLogger.logDebug(
        //   'Tap cancelled',
        //   tag: 'AnimatedScaleOnTap',
        // );
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: widget.child,
      ),
    );
  }
}
