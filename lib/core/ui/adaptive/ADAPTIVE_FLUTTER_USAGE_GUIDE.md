Here's a `ADAPTIVE_FLUTTER_USAGE_GUIDE.md` file that explains **when to use** each component in the
development lifecycle:

```markdown
# Adaptive Flutter Usage Guide

When to use each adaptive component in your Flutter project lifecycle.

## 🏗️ Project Setup Phase

### `platform_utils.dart`

**When to use**:

- Initial app configuration
- Platform-specific initialization
- When you need to branch logic by OS (Android/iOS/Web)

### `system_integration.dart`

**When to use**:

- In `main()` before running app
- When configuring status bar/navigation bar
- When setting app-wide orientation locks

## 🎨 UI Development Phase

### Core Layout Components

| File | When to Use |
|------|-------------|
| `adaptive_scaffold.dart` | As your root widget for all screens |
| `adaptive_navigation.dart` | When implementing app navigation |
| `adaptive_grid.dart` | For responsive list/grid layouts |

### Responsive Helpers

| File | When to Use |
|------|-------------|
| `screen_utils.dart` | Whenever you need device size info |
| `breakpoints.dart` | When creating responsive UIs with breakpoints |
| `orientation_utils.dart` | When building landscape/portrait specific layouts |

## ✨ Styling Phase

### Visual Adaptation

| File | When to Use |
|------|-------------|
| `app_theme.dart` | In MaterialApp/CupertinoApp theme |
| `adaptive_text_scaler.dart` | For all text styles in your app |
| `spacing_utils.dart` | Instead of hardcoded padding/margins |
| `asset_scaler.dart` | When displaying icons/images |

## 🖱️ Interaction Phase

| File | When to Use |
|------|-------------|
| `touch_utils.dart` | For interactive elements (buttons, tappable items) |
| `input_mode.dart` | When optimizing for mouse/touch input differences |
| `animation_utils.dart` | When implementing animations |

## 🌐 Localization Phase

### `locale_utils.dart`

**When to use**:

- When implementing RTL languages
- When handling text scaling accessibility
- When mirroring layouts for RTL

## ⚡ Performance Optimization

### `performance_utils.dart`

**When to use**:

- When loading images/assets
- When rendering large lists
- On low-end devices

## 🛠️ Special Cases

| File | When to Use |
|------|-------------|
| `device_type.dart` | When detecting foldables/tablets |
| `adaptive_dialogs.dart` | When showing alerts/confirmations |
| `adaptive_extensions.dart` | Throughout widgets for convenience methods |

## Development Workflow Example

1. **Initial Setup**:
   ```dart
   void main() {
     SystemIntegration.setSystemUIOverlay();
     SystemIntegration.setPreferredOrientations();
     runApp(MyApp());
   }
   ```

2. **App Widget**:
   ```dart
   class MyApp extends StatelessWidget {
     @override
     Widget build(BuildContext context) {
       return MaterialApp(
         theme: AppTheme.getTheme(context),
         home: AdaptiveScaffold(body: HomePage()),
       );
     }
   }
   ```

3. **Building a Screen**:
   ```dart
   class HomePage extends StatelessWidget {
     @override
     Widget build(BuildContext context) {
       return Padding(
         padding: SpacingUtils.scaledPadding(context, horizontal: 16),
         child: Column(
           children: [
             Text('Title', style: TextScaler.responsiveTextStyle(context, fontSize: 24)),
             AdaptiveGrid(children: [...]),
           ],
         ),
       );
     }
   }
   ```

## When NOT to Use

1. **For platform-specific UI**:
    - Use Flutter's built-in `Platform.isX` instead of these utilities when you need very specific
      platform behavior

2. **Simple apps**:
    - These utilities may be overkill for apps with only mobile support

3. **Performance-critical widgets**:
    - Avoid using the scaling utilities in animations running at 60fps

```

This guide provides:
1. **Phase-based organization** - When to implement each component
2. **Practical usage examples** - Concrete scenarios for each file
3. **Workflow integration** - How they fit in development process
4. **Anti-patterns** - When not to use certain utilities

The file is optimized for:
- Quick scanning with emoji headers
- Clear decision-making tables
- Practical copy-paste examples
- Balanced completeness vs. brevity