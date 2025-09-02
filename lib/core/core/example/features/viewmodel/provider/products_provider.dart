// import 'package:flutter/foundation.dart';
// import 'package:get_it/get_it.dart';
//
// import '../../data/model/products_model.dart';
// import '../../data/service/products_service.dart';
//
// class ProductProvider with ChangeNotifier {
//   final ProductService _productService = GetIt.instance<ProductService>();
//
//   List<Product> _products = [];
//   bool _isLoading = false;
//   String? _error;
//   int _currentPage = 1;
//   bool _hasMore = true;
//
//   List<Product> get products => _products;
//   bool get isLoading => _isLoading;
//   String? get error => _error;
//   bool get hasMore => _hasMore;
//
//   Future<void> fetchProducts({
//     Map<String, dynamic>? query,
//     Map<String, dynamic>? headers,
//     bool cacheFirst = true,
//   }) async {
//     if (_isLoading || !_hasMore) return;
//
//     _isLoading = true;
//     _error = null;
//     notifyListeners();
//
//     try {
//       final response = await _productService.getProducts(
//         query: query,
//         headers: headers,
//         cacheFirst: cacheFirst,
//       );
//       _products = response.items;
//       _currentPage = response.currentPage;
//       _hasMore = response.hasMore;
//     } catch (e) {
//       _error = e.toString();
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
// }
