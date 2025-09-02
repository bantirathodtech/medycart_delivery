import 'package:flutter/material.dart';

import '../../../../features/auth/ui/screens/profile/profile_screen.dart';
import '../../../../features/auth/ui/screens/splash/splash_screen.dart';
import '../../../../features/auth/ui/screens/username/username_login_screen.dart';
import '../../../../features/collection_report/collection_report_screen.dart';
import '../../../../features/delivery_payment/delivery_payment_screen.dart';
import '../../../../features/home/home_screen.dart';
import '../../../../features/notification/notifications_screen.dart';
import '../../../../features/order_details/order_details_screen.dart';
import '../../../states/helpers/provider_helper.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String usernameLogin = '/username-login';
  static const String profile = '/profile';
  static const String main = '/main';
  static const String homeScreen = '/home_screen';
  static const String notifications = '/notifications';

  static const String ordersList = '/orders_list';
  static const String orderDetails = '/order_details';
  static const String deliveryPayment = '/delivery_payment';
  static const String collectionReport = '/collection_report';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      splash: (context) => const SplashScreen(),
      usernameLogin: (context) => const UsernameLoginScreen(),
      profile: (context) => const ProfileScreen(),

      // FIXED: Use ProvidersHelper instead of context.read
      main: (context) {
        // Get deliveryBoyId from auth provider using ProvidersHelper
        final authProvider = ProvidersHelper.auth(context, listen: false);
        final deliveryBoyId = authProvider.user?.deliveryBoyId ?? '';
        return HomeScreen(deliveryBoyId: deliveryBoyId);
      },

      // Orders List Screen displaying inside Home Screen after login
      homeScreen: (context) {
        final deliveryBoyId =
            ModalRoute.of(context)!.settings.arguments as String? ?? '';
        return HomeScreen(deliveryBoyId: deliveryBoyId);
      },

      notifications: (context) => const NotificationsScreen(),

      // Order Details Screen with arguments: orderId and orderTotal
      orderDetails: (context) {
        final args =
            ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
        final orderId = args?['orderId']?.toString() ?? '';
        final orderTotal = (args?['orderTotal'] as num?)?.toDouble() ?? 0.0;
        return OrderDetailsScreen(
          orderId: orderId,
          orderTotal: orderTotal,
        );
      },

      // Delivery & Payment Collection Screen with arguments: orderId and orderTotal
      deliveryPayment: (context) {
        final args =
            ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
        final orderId = args?['orderId']?.toString() ?? '';
        final orderTotal = (args?['orderTotal'] as num?)?.toDouble() ?? 0.0;
        return DeliveryPaymentScreen(
          orderId: orderId,
          orderTotal: orderTotal,
        );
      },

      // Collection Report Screen with argument: deliveryBoyId
      collectionReport: (context) {
        final args =
            ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
        final deliveryBoyId = args?['deliveryBoyId']?.toString() ?? '';
        return CollectionReportScreen(deliveryBoyId: deliveryBoyId);
      },
    };
  }
}
