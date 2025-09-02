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

    if (response == null || response is! List) {
      throw Exception('Invalid order list response');
    }
    return (response).map((e) => OrderModel.fromJson(e)).toList();
  }
}
