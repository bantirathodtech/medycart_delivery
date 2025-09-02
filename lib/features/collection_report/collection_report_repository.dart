import '../../core/api/shared/service/api_service.dart';
import 'collection_report_model.dart';

class CollectionReportRepository {
  final ApiService _apiService = ApiService();

  Future<Map<String, dynamic>> fetchCollectionReport(
      String deliveryBoyId, String collectedDate) async {
    final response = await _apiService.post(
      'boy_collection_api.php',
      {
        'delivery_boy_id': deliveryBoyId,
        'collected_date': collectedDate,
      },
      forceFormData: true,
    );

    if (response == null) {
      throw Exception('No response from server');
    }

    // Parse the response
    final List<CollectionReportModel> orders = [];
    CollectionSummaryModel? summary;

    if (response is Map<String, dynamic>) {
      // Parse orders
      if (response['orders'] is List) {
        orders.addAll((response['orders'] as List)
            .map((e) => CollectionReportModel.fromJson(e))
            .toList());
      }

      // Parse summary
      if (response['summary'] is Map<String, dynamic>) {
        summary = CollectionSummaryModel.fromJson(response['summary']);
      }
    }

    return {
      'orders': orders,
      'summary': summary,
    };
  }
}
