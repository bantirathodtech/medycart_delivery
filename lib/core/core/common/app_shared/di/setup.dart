// import 'package:get_it/get_it.dart';
// import 'package:hive/hive.dart';
// import 'package:sentry/sentry.dart';
//
// import '../../../example/features/data/service/cart_service.dart';
// import '../../../example/features/data/service/products_service.dart';
// import '../../../service/config/config_loader.dart';
// import '../../../service/network/cache/hive_cache.dart';
// import '../../../service/network/client/base_client.dart';
// import '../../../service/network/client/dio_client.dart';
// import '../../../service/network/interceptors/auth_interceptor.dart';
// import '../../../service/network/interceptors/cache_interceptor.dart';
// import '../../../service/network/interceptors/error_interceptor.dart';
// import '../../../service/network/interceptors/logging_interceptor.dart';
// import '../../../service/network/interceptors/retry_interceptor.dart';
//
// final getIt = GetIt.instance;
//
// Future<void> setupDependencies() async {
//   // Load API configuration
//   final config = await ApiConfig.load();
//
//   // Initialize Hive cache
//   final hiveBox = await Hive.openBox('cache');
//   final cache = HiveCache(hiveBox, ttl: Duration(hours: 1));
//
//   // Initialize Sentry for monitoring
//   final sentryHub = Hub(
//     SentryOptions()..dsn = 'your-sentry-dsn', // Replace with your Sentry DSN
//   );
//
//   // Initialize DioClient with mixins and interceptors
//   final dioClient = DioClient(
//     baseUrl: config.baseUrl,
//     cache: cache,
//     interceptors: [
//       AuthInterceptor(
//         () async => 'your-auth-token', // Replace with actual token retrieval
//         refreshToken: () async =>
//             'your-new-token', // Replace with token refresh logic
//       ),
//       CacheInterceptor(cache),
//       LoggingInterceptor(),
//       RetryInterceptor(
//         policy: RetryPolicy(
//           maxRetries: 3,
//           baseDelay: Duration(seconds: 1),
//           retryStatusCodes: {500, 502, 503, 504},
//         ),
//       ),
//       ErrorInterceptor(),
//     ],
//   )
//       // ..configureAuth(
//       //   initialToken: 'your-auth-token', // Replace with actual token
//       //   tokenRefresher: () async => 'your-new-token', // Replace with refresh logic
//       // )
//       // ..configureCache(cache)
//       // ..addMonitoringAdapter(SentryAdapter(sentryHub),),
//       ;
//
//   // Register dependencies
//   getIt.registerSingleton<BaseClient>(dioClient);
//   getIt.registerSingleton<ProductService>(ProductService(getIt<BaseClient>()));
//   getIt.registerSingleton<CartService>(CartService(getIt<BaseClient>()));
// }
