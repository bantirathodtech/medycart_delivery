// import 'package:flutter/foundation.dart';
// import 'package:get_it/get_it.dart';
//
// import '../../data/model/cart_response.dart';
// import '../../data/service/cart_service.dart';
//
// class CartProvider with ChangeNotifier {
//   final CartService _cartService = GetIt.instance<CartService>();
//
//   CartResponse? _cartResponse;
//   bool _isLoading = false;
//   String? _error;
//
//   CartResponse? get cartResponse => _cartResponse;
//   bool get isLoading => _isLoading;
//   String? get error => _error;
//
//   Future<void> addToCart({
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
//     _isLoading = true;
//     _error = null;
//     notifyListeners();
//
//     try {
//       _cartResponse = await _cartService.addToCart(
//         customerId: customerId,
//         productId: productId,
//         quantity: quantity,
//         areaId: areaId,
//         sellerId: sellerId,
//         sellerProductId: sellerProductId,
//         orderStatus: orderStatus,
//         couponCodeId: couponCodeId,
//         totalOrderAmount: totalOrderAmount,
//         discountAmount: discountAmount,
//         headers: headers,
//       );
//     } catch (e) {
//       _error = e.toString();
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
// }
