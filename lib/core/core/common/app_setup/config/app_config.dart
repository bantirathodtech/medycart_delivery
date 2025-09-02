import 'package:flutter/material.dart';

class AppConfig {
  static const String title = 'App Name';
  static const bool debugShowCheckedModeBanner = false;
  static const String restorationScopeId = 'app_name';

  static MaterialApp applyConfig({
    required ThemeData theme,
    required ThemeData darkTheme,
    required ThemeMode themeMode,
    required Map<String, WidgetBuilder> routes,
    required String initialRoute,
    required Iterable<Locale> supportedLocales,
    required Iterable<LocalizationsDelegate> localizationsDelegates,
  }) {
    return MaterialApp(
      title: title,
      debugShowCheckedModeBanner: debugShowCheckedModeBanner,
      restorationScopeId: restorationScopeId,
      theme: theme,
      darkTheme: darkTheme,
      themeMode: themeMode,
      routes: routes,
      initialRoute: initialRoute,
      supportedLocales: supportedLocales,
      localizationsDelegates: localizationsDelegates,
    );
  }
}
