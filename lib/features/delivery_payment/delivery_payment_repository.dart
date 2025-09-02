import '../../core/api/shared/service/api_service.dart';

class DeliveryPaymentRepository {
  final ApiService _apiService = ApiService();

  /// Mark order as delivered and payment collected
  Future<bool> markDeliveredAndPaid(String orderId, double payingAmount) async {
    final response = await _apiService.post(
      'pay_deliver_api.php',
      {
        'order_id': orderId,
        'paying_amount': payingAmount.toString(),
      },
      forceFormData: true,
    );

    if (response == null) {
      throw Exception('No response from server');
    }

    // if (response is Map && response['status'] == 'success') {
    //   return true;
    // } else {
    //   throw Exception(
    //       response['message'] ?? 'Failed to mark delivered and paid');
    // }

    // FIXED: Check for both 'Success' (capital S) and 'success' (lowercase s)
    if (response is Map &&
        (response['status']?.toString().toLowerCase() == 'success')) {
      return true;
    } else {
      throw Exception(
          response['message'] ?? 'Failed to mark delivered and paid');
    }
  }
}
