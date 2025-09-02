library shimmer_config;

import 'package:flutter/material.dart';
import 'package:medycart_delivery/core/loading/shimmer_effects/shimmer_complex_cards/shimmer_complex_cards.dart';
import 'package:medycart_delivery/core/loading/shimmer_effects/shimmer_custom_effect/shimmer_custom_effect.dart';
import 'package:medycart_delivery/core/loading/shimmer_effects/shimmer_listview_custom/shimmer_listview_custom.dart';
import 'package:medycart_delivery/core/loading/shimmer_effects/shimmer_listview_default/shimmer_listview_default.dart';
import 'package:medycart_delivery/core/loading/shimmer_effects/shimmer_paragraphs/shimmer_paragraphs.dart';
import 'package:medycart_delivery/core/loading/shimmer_effects/shimmer_theme/shimmer_theme.dart';

/// Central access point for all shimmer effects with dot notation.
/// Provides easy access to all shimmer components through a unified interface.
///
/// Example usage:
/// ```dart
/// ShimmerEffects.theme(child: MaterialApp(home: MyHomePage()));
/// ShimmerEffects.listviewDefault(isLoading: true);
/// ```
class ShimmerEffects {
  const ShimmerEffects._();

  /// Access to theme configuration for consistent shimmer styling
  static const theme = ShimmerThemeConfig();

  /// Access to default list view shimmer effects
  static const listviewDefault = ShimmerListViewDefaultConfig();

  /// Access to custom list view shimmer effects
  static const listviewCustom = ShimmerListViewCustomConfig();

  /// Access to complex cards shimmer effects
  static const complexCards = ShimmerComplexCardsConfig();

  /// Access to paragraph text shimmer effects
  static const paragraphs = ShimmerParagraphsConfig();

  /// Access to custom gradient shimmer effects
  static const customEffect = ShimmerCustomEffectConfig();
}

/// Configuration wrapper for ShimmerTheme
class ShimmerThemeConfig {
  const ShimmerThemeConfig();

  Widget call({
    required Widget child,
    LinearGradient? shimmerGradient,
    LinearGradient? darkShimmerGradient,
  }) {
    return ShimmerTheme(
      child: child,
      shimmerGradient: shimmerGradient,
      darkShimmerGradient: darkShimmerGradient,
    );
  }
}

/// Configuration wrapper for ShimmerListViewDefault
class ShimmerListViewDefaultConfig {
  const ShimmerListViewDefaultConfig();

  Widget call({
    required bool isLoading,
    int itemCount = 5,
    Widget child = const Center(child: Text("Content")),
  }) {
    return ShimmerListViewDefault(
      isLoading: isLoading,
      itemCount: itemCount,
      child: child,
    );
  }
}

/// Configuration wrapper for ShimmerListViewCustom
class ShimmerListViewCustomConfig {
  const ShimmerListViewCustomConfig();

  Widget call({
    required bool isLoading,
    int itemCount = 5,
    Widget child = const Center(child: Text("Content")),
  }) {
    return ShimmerListViewCustom(
      isLoading: isLoading,
      itemCount: itemCount,
      child: child,
    );
  }
}

/// Configuration wrapper for ShimmerComplexCards
class ShimmerComplexCardsConfig {
  const ShimmerComplexCardsConfig();

  Widget call({
    required bool isLoading,
    int itemCount = 5,
    Widget child = const Center(child: Text("Content")),
  }) {
    return ShimmerComplexCards(
      isLoading: isLoading,
      itemCount: itemCount,
      child: child,
    );
  }
}

/// Configuration wrapper for ShimmerParagraphs
class ShimmerParagraphsConfig {
  const ShimmerParagraphsConfig();

  Widget call({
    required bool isLoading,
    int paragraphCount = 3,
    int linesPerParagraph = 4,
    Widget child = const Center(child: Text("Content")),
  }) {
    return ShimmerParagraphs(
      isLoading: isLoading,
      paragraphCount: paragraphCount,
      linesPerParagraph: linesPerParagraph,
      child: child,
    );
  }
}

/// Configuration wrapper for ShimmerCustomEffect
class ShimmerCustomEffectConfig {
  const ShimmerCustomEffectConfig();

  Widget call({
    required bool isLoading,
    LinearGradient? customGradient,
    Widget child = const Center(
      child: CircleAvatar(
        radius: 50,
        backgroundColor: Colors.blue,
        child: Icon(Icons.person, size: 40, color: Colors.white),
      ),
    ),
  }) {
    return ShimmerCustomEffect(
      isLoading: isLoading,
      customGradient: customGradient,
      child: child,
    );
  }
}
