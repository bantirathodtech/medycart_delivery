class OrderModel {
  final String orderId;
  final String customerName;
  final String phone;
  final String address;
  final double orderValue;
  final String paymentType;

  OrderModel({
    required this.orderId,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.orderValue,
    required this.paymentType,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    // Build customer name from first_name and last_name
    final firstName = json['first_name'] ?? '';
    final lastName = json['last_name'] ?? '';
    final customerName = '$firstName $lastName'.trim();

    // Build address from multiple fields
    final hnoStreet = json['hno_street_name'] ?? '';
    final city = json['city_name'] ?? '';
    final pincode = json['pincode'] ?? '';
    final address = '$hnoStreet, $city - $pincode'.trim();

    // Get phone number from correct field
    final phone = json['phone_number'] ?? '';

    // Get order value from correct field
    final orderValue =
        double.tryParse(json['total_order_amount'].toString()) ?? 0.0;

    // Get payment type from correct field
    final paymentType = json['mode_of_payment'] ?? '';

    return OrderModel(
      orderId: json['order_id'].toString(),
      customerName: customerName,
      phone: phone,
      address: address,
      orderValue: orderValue,
      paymentType: paymentType,
    );
  }
}
