import 'package:get_it/get_it.dart';

import '../../../features/auth/data/repository/form-data/auth_repository.dart';
import '../../../features/auth/viewmodel/auth_provider.dart';
import '../../../features/collection_report/collection_report_provider.dart';
import '../../../features/collection_report/collection_report_repository.dart';
import '../../../features/delivery_payment/delivery_payment_provider.dart';
import '../../../features/delivery_payment/delivery_payment_repository.dart';
import '../../../features/home/order_provider.dart';
import '../../../features/home/order_repository.dart';
import '../../../features/notification/notification_provider.dart';
import '../../../features/order_details/order_details_provider.dart';
import '../../../features/order_details/order_details_repository.dart';
import '../../api/shared/service/api_service.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Core API service
  getIt.registerSingleton<ApiService>(ApiService());

  // Auth
  getIt.registerSingleton<AuthRepository>(AuthRepository());
  getIt.registerSingleton<AuthProvider>(AuthProvider());

  // Notification
  getIt.registerSingleton<NotificationProvider>(NotificationProvider());

  // Orders
  getIt.registerSingleton<OrderRepository>(OrderRepository());
  getIt.registerSingleton<OrderProvider>(OrderProvider());

  // Order Details
  getIt.registerSingleton<OrderDetailsRepository>(OrderDetailsRepository());
  getIt.registerSingleton<OrderDetailsProvider>(OrderDetailsProvider());

  // Delivery & Payment
  getIt.registerSingleton<DeliveryPaymentRepository>(
      DeliveryPaymentRepository());
  getIt.registerSingleton<DeliveryPaymentProvider>(DeliveryPaymentProvider());

  // Collection Report
  getIt.registerSingleton<CollectionReportRepository>(
      CollectionReportRepository());
  getIt.registerSingleton<CollectionReportProvider>(CollectionReportProvider());

  print('Service locator setup complete');
}
