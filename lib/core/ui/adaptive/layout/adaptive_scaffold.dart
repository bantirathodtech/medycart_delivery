import 'package:flutter/material.dart';

import '../core/screen_utils.dart';
import 'adaptive_navigation.dart';

class AdaptiveScaffold extends StatelessWidget {
  final Widget body;
  final String? title;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final Widget? drawer;
  final Widget? endDrawer;

  const AdaptiveScaffold({
    super.key,
    required this.body,
    this.title,
    this.actions,
    this.floatingActionButton,
    this.drawer,
    this.endDrawer,
  });

  @override
  Widget build(BuildContext context) {
    if (ScreenUtils.isDesktop(context)) {
      return _DesktopScaffold(
        body: body,
        title: title,
        actions: actions,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: title != null ? Text(title!) : null,
        actions: actions,
      ),
      body: body,
      floatingActionButton: floatingActionButton,
      drawer: drawer,
      endDrawer: endDrawer,
    );
  }
}

class _DesktopScaffold extends StatelessWidget {
  final Widget body;
  final String? title;
  final List<Widget>? actions;

  const _DesktopScaffold({
    super.key,
    required this.body,
    this.title,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const AdaptiveNavigationRail(
            selectedIndex: 0,
          ),
          Expanded(
            child: Column(
              children: [
                if (title != null || actions != null)
                  AppBar(
                    title: title != null ? Text(title!) : null,
                    actions: actions,
                    automaticallyImplyLeading: false,
                  ),
                Expanded(child: body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
