import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/platform_utils.dart';
import '../core/screen_utils.dart';

class AdaptiveNavigation {
  static Widget getNavigation(BuildContext context, Widget child) {
    final navItems = [
      const BottomNavigationBarItem(
        icon: Icon(Icons.home),
        label: 'Home',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.settings),
        label: 'Settings',
      ),
    ];

    if (ScreenUtils.isDesktop(context)) {
      return Row(
        children: [
          AdaptiveNavigationRail(
              selectedIndex: 0), // Use actual index in real app
          Expanded(child: child),
        ],
      );
    }

    return Scaffold(
      body: child,
      bottomNavigationBar: PlatformUtils.isIOS
          ? CupertinoTabBar(items: navItems)
          : BottomNavigationBar(items: navItems),
    );
  }
}

class AdaptiveNavigationRail extends StatelessWidget {
  final int selectedIndex;

  const AdaptiveNavigationRail({
    super.key,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      extended:
          ScreenUtils.getScreenSize(context).index >= ScreenSize.large.index,
      selectedIndex: selectedIndex,
      destinations: const [
        NavigationRailDestination(
          icon: Icon(Icons.home),
          label: Text('Home'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.settings),
          label: Text('Settings'),
        ),
      ],
    );
  }
}
