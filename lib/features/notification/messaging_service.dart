// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:get_it/get_it.dart';
//
// //
// import '../../core/log/logging.dart';
// import 'notification_model.dart';
// import 'notification_provider.dart';
//
// class MessagingService {
//   final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
//   final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();
//   final NotificationProvider _notificationProvider =
//       GetIt.instance<NotificationProvider>();
//
//   Future<void> initialize() async {
//     // Request permission for notifications
//     NotificationSettings settings = await _firebaseMessaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//     AppLogger.logDebug(
//         'Notification permission status: ${settings.authorizationStatus}',
//         tag: 'MessagingService');
//
//     // Initialize local notifications
//     const AndroidInitializationSettings androidSettings =
//         AndroidInitializationSettings('@drawable/ic_notification');
//     const InitializationSettings initializationSettings =
//         InitializationSettings(android: androidSettings);
//     await _localNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse response) {
//         // Handle notification tap
//         AppLogger.logDebug('Notification tapped: ${response.payload}',
//             tag: 'MessagingService');
//       },
//     );
//
//     // Create a notification channel for Android
//     const AndroidNotificationChannel channel = AndroidNotificationChannel(
//       'high_importance_channel',
//       'High Importance Notifications',
//       description: 'This channel is used for important notifications.',
//       importance: Importance.high,
//     );
//     await _localNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//             AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);
//
//     // Handle foreground messages
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       AppLogger.logDebug('Foreground message received: ${message.data}',
//           tag: 'MessagingService');
//       final notification =
//           NotificationModel.fromFirebaseMessage(message.data, DateTime.now());
//       _notificationProvider.addNotification(notification);
//       _showLocalNotification(message);
//     });
//
//     // Handle background messages
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//
//     // Handle notification tap when app is opened from a terminated state
//     RemoteMessage? initialMessage =
//         await _firebaseMessaging.getInitialMessage();
//     if (initialMessage != null) {
//       AppLogger.logDebug(
//           'App opened from terminated state: ${initialMessage.data}',
//           tag: 'MessagingService');
//       final notification = NotificationModel.fromFirebaseMessage(
//           initialMessage.data, DateTime.now());
//       _notificationProvider.addNotification(notification);
//     }
//
//     // Handle notification tap when app is in background
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       AppLogger.logDebug('App opened from background: ${message.data}',
//           tag: 'MessagingService');
//       final notification =
//           NotificationModel.fromFirebaseMessage(message.data, DateTime.now());
//       _notificationProvider.addNotification(notification);
//     });
//
//     // Get and log FCM token
//     String? token = await _firebaseMessaging.getToken();
//     AppLogger.logDebug('FCM Token: $token', tag: 'MessagingService');
//   }
//
//   Future<void> _showLocalNotification(RemoteMessage message) async {
//     final String? title = message.notification?.title;
//     final String? body = message.notification?.body;
//
//     if (title != null && body != null) {
//       await _localNotificationsPlugin.show(
//         message.hashCode,
//         title,
//         body,
//         NotificationDetails(
//           android: AndroidNotificationDetails(
//             'high_importance_channel',
//             'High Importance Notifications',
//             channelDescription:
//                 'This channel is used for important notifications.',
//             importance: Importance.high,
//             priority: Priority.high,
//             icon: '@drawable/ic_notification',
//           ),
//         ),
//         payload: message.data.toString(),
//       );
//     }
//   }
// }
//
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   AppLogger.logDebug('Background message received: ${message.data}',
//       tag: 'MessagingService');
//   final notification =
//       NotificationModel.fromFirebaseMessage(message.data, DateTime.now());
//   GetIt.instance<NotificationProvider>().addNotification(notification);
// }
