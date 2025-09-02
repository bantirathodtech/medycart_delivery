class CollectionReportModel {
  final String deliveryBoyId;
  final String orderId;
  final double collectedAmount;
  final String selectedDate;

  CollectionReportModel({
    required this.deliveryBoyId,
    required this.orderId,
    required this.collectedAmount,
    required this.selectedDate,
  });

  factory CollectionReportModel.fromJson(Map<String, dynamic> json) {
    return CollectionReportModel(
      deliveryBoyId: json['delivery_boy_id'].toString(),
      orderId: json['order_id'].toString(),
      collectedAmount:
          double.tryParse(json['collected_amount'].toString()) ?? 0.0,
      selectedDate: json['selected_date'] ?? '',
    );
  }
}

class CollectionSummaryModel {
  final String deliveryBoyId;
  final String selectedDate;
  final double totalCollectedAmount;

  CollectionSummaryModel({
    required this.deliveryBoyId,
    required this.selectedDate,
    required this.totalCollectedAmount,
  });

  factory CollectionSummaryModel.fromJson(Map<String, dynamic> json) {
    return CollectionSummaryModel(
      deliveryBoyId: json['delivery_boy_id'].toString(),
      selectedDate: json['selected_date'] ?? '',
      totalCollectedAmount:
          double.tryParse(json['total_collected_amount'].toString()) ?? 0.0,
    );
  }
}
