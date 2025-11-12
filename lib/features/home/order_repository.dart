import '../../core/api/shared/service/api_service.dart';
import 'order_model.dart';

class OrderRepository {
  final ApiService _apiService = ApiService();

  Future<List<OrderModel>> fetchAssignedOrders(String deliveryBoyId) async {
    final response = await _apiService.post(
      'delivery_boy_orders_api.php',
      {'delivery_boy_id': deliveryBoyId},
      forceFormData: true,
    );

    if (response == null) {
      throw Exception('No response from server');
    }

    // Check if response is a Map (which it should be based on the API response)
    if (response is Map<String, dynamic>) {
      final status = response['status'] as String?;
      final message = response['message'] as String?;

      if (status == 'Success' && message == 'No Orders Found') {
        // Return empty list when no orders found
        return [];
      }

      // Check if response contains a list of orders
      if (response.containsKey('orders') && response['orders'] is List) {
        final ordersList = response['orders'] as List;
        return ordersList.map((e) => OrderModel.fromJson(e)).toList();
      }
    }

    // Handle case where response is a list directly
    if (response is List) {
      return response.map((e) => OrderModel.fromJson(e)).toList();
    }

    throw Exception('Invalid order list response format');
  }
}
