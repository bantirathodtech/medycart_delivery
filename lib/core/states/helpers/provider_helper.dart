import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../features/auth/viewmodel/auth_provider.dart';
import '../../../features/collection_report/collection_report_provider.dart';
import '../../../features/delivery_payment/delivery_payment_provider.dart';
import '../../../features/home/order_provider.dart';
import '../../../features/order_details/order_details_provider.dart';

class ProvidersHelper {
  static T of<T extends Object>(BuildContext context, {bool listen = false}) {
    return Provider.of<T>(context, listen: listen);
  }

  // Specific provider shortcuts
  static AuthProvider auth(BuildContext context, {bool listen = false}) =>
      of<AuthProvider>(context, listen: listen);

  static OrderProvider orders(BuildContext context, {bool listen = false}) =>
      of<OrderProvider>(context, listen: listen);

  static OrderDetailsProvider orderDetails(BuildContext context,
          {bool listen = false}) =>
      of<OrderDetailsProvider>(context, listen: listen);

  static DeliveryPaymentProvider deliveryPayment(BuildContext context,
          {bool listen = false}) =>
      of<DeliveryPaymentProvider>(context, listen: listen);

  static CollectionReportProvider collectionReport(BuildContext context,
          {bool listen = false}) =>
      of<CollectionReportProvider>(context, listen: listen);
}
