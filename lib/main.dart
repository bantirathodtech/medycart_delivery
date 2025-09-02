// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/config/app_config.dart';
import 'core/states/di/service_locator.dart';
import 'core/states/provider/providers.dart';
import 'core/ui/navigation/app_navigation_service.dart';
import 'core/ui/navigation/routes/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ScreenUtil
      .ensureScreenSize(); //This is very IMP to use, If not use then in any type of apk not work only direct run from android studio app will be work with display text

  // Debug font loading
  // Debug code to verify font loading
  // try {
  //   debugPrint('==== FONT LOADING VERIFICATION ====');
  //   final manifest = await rootBundle.loadString('AssetManifest.json');
  //   debugPrint('Fonts in manifest: ${manifest.contains('assets/fonts/')}');
  //
  //   // Test loading each font
  //   final fonts = [
  //     'Roboto-Regular.ttf',
  //     'Roboto-Bold.ttf',
  //     'Roboto-Italic.ttf',
  //     'Roboto-Light.ttf',
  //     'Roboto-Medium.ttf'
  //   ];
  //
  //   for (final font in fonts) {
  //     try {
  //       final data = await rootBundle.load('assets/fonts/$font');
  //       debugPrint('$font loaded successfully (${data.lengthInBytes} bytes)');
  //     } catch (e) {
  //       debugPrint('Error loading $font: $e');
  //     }
  //   }
  // } catch (e) {
  //   debugPrint('Font verification error: $e');
  // }

  // Run heavy initialization in a separate microtask
  await Future.microtask(() async {
    setupServiceLocator();
  });

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppProviders(
      child: Builder(builder: (context) {
        // Initialize ScreenUtil with safer parameters - moved to didChangeDependencies
        // Initialize ScreenUtil here with proper context
        ScreenUtil.init(
          context,
          designSize: const Size(375, 812),
          minTextAdapt: true,
          splitScreenMode: true,
        );

        return MaterialApp(
          // navigatorKey: NavigationService().navigatorKey,
          navigatorKey: AppNavigationService().rootNavigatorKey,

          title: AppConfig.appName,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            fontFamily: 'Roboto',
            textTheme: const TextTheme(
              displayLarge: TextStyle(fontFamily: 'Roboto'),
              displayMedium: TextStyle(fontFamily: 'Roboto'),
              displaySmall: TextStyle(fontFamily: 'Roboto'),
              headlineMedium: TextStyle(fontFamily: 'Roboto'),
              headlineSmall: TextStyle(fontFamily: 'Roboto'),
              titleLarge: TextStyle(fontFamily: 'Roboto'),
              titleMedium: TextStyle(fontFamily: 'Roboto'),
              titleSmall: TextStyle(fontFamily: 'Roboto'),
              bodyLarge: TextStyle(fontFamily: 'Roboto'),
              bodyMedium: TextStyle(fontFamily: 'Roboto'),
              bodySmall: TextStyle(fontFamily: 'Roboto'),
              labelLarge: TextStyle(fontFamily: 'Roboto'),
              labelSmall: TextStyle(fontFamily: 'Roboto'),
            ).apply(
              bodyColor: Colors.black,
              displayColor: Colors.black,
            ),
            primaryColor: Colors.green,
            scaffoldBackgroundColor: Colors.white,
          ),
          initialRoute: AppRoutes.splash,
          // initialRoute: AppRoutes.homeScreen,
          routes: AppRoutes.getRoutes(),
        );
      }),
    );
  }
}
