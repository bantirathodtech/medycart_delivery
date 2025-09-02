// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../viewmodel/provider/products_provider.dart';
// import '../widgets/product_item.dart';
//
// class ProductListScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     final productProvider = Provider.of<ProductProvider>(context);
//
//     return Scaffold(
//       appBar: AppBar(title: Text('Products')),
//       body: productProvider.isLoading
//           ? Center(child: CircularProgressIndicator())
//           : productProvider.error != null
//               ? Center(child: Text('Error: ${productProvider.error}'))
//               : ListView.builder(
//                   itemCount: productProvider.products.length,
//                   itemBuilder: (context, index) {
//                     return ProductItem(
//                         product: productProvider.products[index]);
//                   },
//                 ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           productProvider.fetchProducts(
//             query: {'category_id': '2'}, // Example query
//             headers: {'Custom-Header': 'value'}, // Example custom header
//             cacheFirst: true,
//           );
//         },
//         child: Icon(Icons.refresh),
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         items: [
//           BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Products'),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.shopping_cart), label: 'Cart'),
//         ],
//         onTap: (index) {
//           if (index == 1) Navigator.pushNamed(context, '/cart');
//         },
//       ),
//     );
//   }
// }
