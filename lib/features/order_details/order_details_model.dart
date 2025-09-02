class OrderDetailsModel {
  final String orderItemId;
  final String customerId;
  final String productId;
  final String productName;
  final int quantity;
  final double price;
  final String medicalShopName;
  final String sellerName;

  OrderDetailsModel({
    required this.orderItemId,
    required this.customerId,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.medicalShopName,
    required this.sellerName,
  });

  factory OrderDetailsModel.fromJson(Map<String, dynamic> json) {
    return OrderDetailsModel(
      orderItemId: json['order_item_id'].toString(),
      customerId: json['customer_id'].toString(),
      productId: json['product_id'].toString(),
      productName: json['product_name'] ?? '',
      quantity: int.tryParse(json['order_item_quantity'].toString()) ?? 0,
      price: double.tryParse(json['order_item_price'].toString()) ?? 0.0,
      medicalShopName: json['seller_shop_name'] ?? '',
      sellerName: json['seller_name'] ?? '',
    );
  }
}
