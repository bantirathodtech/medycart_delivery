// import 'package:dio/dio.dart';
// import '../../../../service/exceptions/api_exception.dart';
// import '../../../../service/exceptions/network_exception.dart';
// import '../../../../service/exceptions/validation_exception.dart';
// import '../../../../service/network/client/base_client.dart';
// import '../../../../service/network/utils/connectivity.dart';
// import '../../../../service/utils/logging.dart';
// import '../model/cart_response.dart';
//
// class CartService {
//   final BaseClient _client;
//
//   CartService(this._client);
//
//   Future<CartResponse> addToCart({
//     required int customerId,
//     required int productId,
//     required int quantity,
//     required int areaId,
//     required int sellerId,
//     required int sellerProductId,
//     required int orderStatus,
//     required int couponCodeId,
//     required double totalOrderAmount,
//     required double discountAmount,
//     Map<String, dynamic>? headers,
//   }) async {
//     // Validate inputs
//     if (quantity <= 0) {
//       Logging.error('Invalid quantity', 'CartService');
//       throw ValidationException(
//           field: 'quantity', message: 'Quantity must be positive');
//     }
//     if (totalOrderAmount < 0) {
//       Logging.error('Invalid total order amount', 'CartService');
//       throw ValidationException(
//           field: 'total_order_amount',
//           message: 'Total order amount cannot be negative');
//     }
//
//     if (!await NetworkConnectivity.isConnected) {
//       Logging.error('No internet connection', 'CartService');
//       throw NetworkException.noInternet();
//     }
//
//     try {
//       Logging.info('Adding to cart', 'CartService');
//       final formData = FormData.fromMap({
//         'customer_id': customerId.toString(),
//         'product_id': productId.toString(),
//         'quantity': quantity.toString(),
//         'area_id': areaId.toString(),
//         'seller_id': sellerId.toString(),
//         'seller_product_id': sellerProductId.toString(),
//         'order_status': orderStatus.toString(),
//         'coupon_code_id': couponCodeId.toString(),
//         'total_order_amount': totalOrderAmount.toString(),
//         'discount_amount': discountAmount.toString(),
//       });
//
//       final response = await _client.post(
//         'checkout_address_api.php',
//         data: formData,
//         headers: headers,
//       );
//
//       return CartResponse.fromJson(response);
//     } on ApiException catch (e) {
//       Logging.error('API error: ${e.message}', 'CartService');
//       throw e;
//     } on NetworkException catch (e) {
//       Logging.error('Network error: ${e.message}', 'CartService');
//       throw e;
//     } catch (e) {
//       Logging.error('Unexpected error: $e', 'CartService');
//       throw ApiException(
//         message: 'Unexpected error',
//         code: 'unexpected_error',
//         statusCode: 500,
//       );
//     }
//   }
// }
