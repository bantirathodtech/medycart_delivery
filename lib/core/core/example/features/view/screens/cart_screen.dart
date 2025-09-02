// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../viewmodel/provider/cart_provider.dart';
//
// class CartScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     final cartProvider = Provider.of<CartProvider>(context);
//
//     return Scaffold(
//       appBar: AppBar(title: Text('Cart')),
//       body: cartProvider.isLoading
//           ? Center(child: CircularProgressIndicator())
//           : cartProvider.error != null
//               ? Center(child: Text('Error: ${cartProvider.error}'))
//               : cartProvider.cartResponse != null
//                   ? Center(
//                       child: Text(
//                         'Order ID: ${cartProvider.cartResponse!.orderId}\n'
//                         'Message: ${cartProvider.cartResponse!.message}',
//                       ),
//                     )
//                   : Center(child: Text('Cart is empty')),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           cartProvider.addToCart(
//             customerId: 17,
//             productId: 4,
//             quantity: 1,
//             areaId: 1,
//             sellerId: 2,
//             sellerProductId: 1,
//             orderStatus: 1,
//             couponCodeId: 1,
//             totalOrderAmount: 60.0,
//             discountAmount: 3.0,
//             headers: {'Custom-Header': 'value'}, // Example custom header
//           );
//         },
//         child: Icon(Icons.add_shopping_cart),
//       ),
//     );
//   }
// }
