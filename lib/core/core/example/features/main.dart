// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import '../../common/app_setup/firebase/firebase_setup.dart';
// import '../../common/app_setup/locale/app_localization.dart';
// import '../../common/app_setup/theme/app_theme.dart';
// import '../../common/app_shared/di/setup.dart';
// import '../../common/app_shared/providers/app_providers.dart';
// import '../../common/app_shared/routes/app_routes.dart';
// import '../../common/app_setup/config/app_config.dart';
//
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Hive.initFlutter();
//   await initializeFirebase();
//   await setupDependencies();
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return setupProviders(
//       AppConfig.applyConfig(
//         theme: AppTheme.getLightTheme(),
//         darkTheme: AppTheme.getDarkTheme(),
//         themeMode: AppTheme.getThemeMode(),
//         routes: AppRoutes.getRoutes(),
//         initialRoute: AppRoutes.initialRoute,
//         supportedLocales: AppLocalization.getSupportedLocales(),
//         localizationsDelegates: AppLocalization.getLocalizationsDelegates(),
//       ),
//     );
//   }
// }
