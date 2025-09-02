import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../features/auth/viewmodel/auth_provider.dart';
import '../../../features/collection_report/collection_report_provider.dart';
import '../../../features/delivery_payment/delivery_payment_provider.dart';
import '../../../features/home/order_provider.dart';
import '../../../features/notification/notification_provider.dart';
import '../../../features/order_details/order_details_provider.dart';
import '../di/service_locator.dart';

class AppProviders extends StatelessWidget {
  final Widget child;

  const AppProviders({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>.value(
            value: getIt<AuthProvider>()),
        ChangeNotifierProvider<NotificationProvider>.value(
            value: getIt<NotificationProvider>()),
        ChangeNotifierProvider<OrderProvider>.value(
            value: getIt<OrderProvider>()),
        ChangeNotifierProvider<OrderDetailsProvider>.value(
            value: getIt<OrderDetailsProvider>()),
        ChangeNotifierProvider<DeliveryPaymentProvider>.value(
            value: getIt<DeliveryPaymentProvider>()),
        ChangeNotifierProvider<CollectionReportProvider>.value(
            value: getIt<CollectionReportProvider>()),
        // Uncomment and register if you have TabIndexProvider or any other providers
        // ChangeNotifierProvider<TabIndexProvider>.value(value: getIt<TabIndexProvider>()),
      ],
      child: child,
    );
  }
}
