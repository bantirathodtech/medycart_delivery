# Flutter Skeleton UI - Complete Usage Guide

## 📁 File Structure
lib/
├── main.dart
├── shimmer_config.dart # Central config access point
├── shimmer_effects_usage_guide.md
├── main_usage_example.dart # Comprehensive usage example
└── shimmer_effects/ # Modular component files
├── shimmer_theme.dart
├── shimmer_listview_default.dart
├── shimmer_listview_custom.dart
├── shimmer_complex_cards.dart
├── shimmer_paragraphs.dart
└── shimmer_custom_effect.dart

text

## 🚀 Quick Start

### 1. Add Dependency
```yaml
dependencies:
  flutter_skeleton_ui: ^0.0.6
2. Import Config
dart
import 'shimmer_config.dart';
3. Wrap Your App with Theme
dart
void main() {
  runApp(ShimmerEffects.theme(child: MyApp()));
}
4. Use Shimmer Effects
dart
ShimmerEffects.listviewDefault(isLoading: _isLoading);
ShimmerEffects.complexCards(isLoading: _isLoading);
🎯 Component Usage Guide
1. ShimmerEffects.theme
Purpose: Global shimmer theme configuration
When to use: App root level for consistent styling

dart
ShimmerEffects.theme(
  child: MaterialApp(home: MyHomePage()),
  // Optional custom gradients:
  shimmerGradient: LinearGradient(colors: [/* your colors */]),
  darkShimmerGradient: LinearGradient(colors: [/* dark colors */]),
);
2. ShimmerEffects.listviewDefault
Purpose: Simple list loading states
When to use: Basic lists, settings screens

dart
ShimmerEffects.listviewDefault(
  isLoading: _isLoading,
  itemCount: 5,           // Optional: default 5
  child: YourActualList(), // Your actual list content
);
3. ShimmerEffects.listviewCustom
Purpose: Detailed list items with avatars
When to use: Contact lists, message lists

dart
ShimmerEffects.listviewCustom(
  isLoading: _isLoading,
  itemCount: 3,           // Optional: default 5
  child: YourActualList(),
);
4. ShimmerEffects.complexCards
Purpose: Complex card layouts with multiple elements
When to use: Social media feeds, product cards

dart
ShimmerEffects.complexCards(
  isLoading: _isLoading,
  itemCount: 4,           // Optional: default 5
  child: YourActualCards(),
);
5. ShimmerEffects.paragraphs
Purpose: Text content loading states
When to use: Articles, descriptions, comments

dart
ShimmerEffects.paragraphs(
  isLoading: _isLoading,
  paragraphCount: 2,      // Optional: default 3
  linesPerParagraph: 4,   // Optional: default 4
  child: YourActualText(),
);
6. ShimmerEffects.customEffect
Purpose: Custom gradient and styling
When to use: Brand-specific loading, themed effects

dart
ShimmerEffects.customEffect(
  isLoading: _isLoading,
  customGradient: LinearGradient(
    colors: [Colors.purple, Colors.pink],
  ), // Optional
  child: YourActualContent(),
);
⚡ Best Practices
1. Loading State Management
dart
bool _isLoading = true;

// Simulate data loading
Future.delayed(const Duration(seconds: 2), () {
  setState(() => _isLoading = false);
});

// Manual refresh
void _refresh() {
  setState(() => _isLoading = true);
  fetchData().then((_) => setState(() => _isLoading = false));
}
2. Appropriate Item Counts
dart
// Match shimmer count to expected content
ShimmerEffects.listviewDefault(
  isLoading: _isLoading,
  itemCount: dataList.length, // Dynamic based on actual data
);
3. Responsive Design
dart
// Use MediaQuery for responsive sizing
SkeletonAvatar(
  style: SkeletonAvatarStyle(
    width: MediaQuery.of(context).size.width * 0.2,
  ),
)
4. Accessibility
dart
// Provide meaningful content for screen readers
Skeleton(
  isLoading: _isLoading,
  skeleton: YourShimmer(),
  child: Semantics(
    label: "Loading content",
    child: YourActualContent(),
  ),
)
🎨 Customization Options
Gradient Customization
dart
ShimmerEffects.theme(
  shimmerGradient: LinearGradient(
    colors: [Colors.blue.shade100, Colors.blue.shade300, Colors.blue.shade100],
    stops: [0.1, 0.5, 0.9],
  ),
);
Component Customization
All components support:

isLoading (required): Controls shimmer visibility

child: Actual content to show when not loading

Component-specific parameters (itemCount, linesPerParagraph, etc.)

🔧 Troubleshooting
Common Issues:
Shimmer not showing: Ensure isLoading is true

Gradient issues: Use LinearGradient specifically

Layout errors: Wrap in appropriate containers (SizedBox, Padding)

Performance Tips:
Use const constructors where possible

Avoid excessive item counts

Use shrinkWrap: true for ListViews inside columns

📱 Example App
The main_usage_example.dart file provides a complete implementation demonstrating:

Multiple shimmer types in one screen

Loading state management

Refresh functionality

Responsive design

Custom gradient effects

📚 Additional Resources
flutter_skeleton_ui Pub.dev

Flutter Shimmer Documentation

Material Design Loading Patterns

🤝 Contributing
When extending this package:

Keep components modular

Maintain consistent API

Add comprehensive documentation

Include usage examples

📄 License
This implementation follows standard Flutter package conventions and is designed for easy integration and maintenance.

text

This complete implementation provides:
1. ✅ Clean, documented code for all 9 files
2. ✅ Central config access with dot notation
3. ✅ Comprehensive usage examples
4. ✅ Complete documentation
5. ✅ Best practices and troubleshooting guide
6. ✅ Modular and maintainable structure