import '../../core/api/shared/service/api_service.dart';
import 'order_details_model.dart';

class OrderDetailsRepository {
  final ApiService _apiService = ApiService();

  Future<List<OrderDetailsModel>> fetchOrderDetails(String orderId) async {
    final response = await _apiService.post(
      'delivery_boy_order_items_api.php',
      {'order_id': orderId},
      forceFormData: true,
    );

    if (response == null || response is! List) {
      throw Exception('Invalid order details response');
    }

    return (response).map((e) => OrderDetailsModel.fromJson(e)).toList();
  }
}
