// import '../../../../service/exceptions/api_exception.dart';
// import '../../../../service/exceptions/network_exception.dart';
// import '../../../../service/network/client/base_client.dart';
// import '../../../../service/network/models/paginated_response.dart';
// import '../../../../service/network/utils/connectivity.dart';
// import '../../../../service/utils/logging.dart';
// import '../model/products_model.dart';
//
// class ProductService {
//   final BaseClient _client;
//
//   ProductService(this._client);
//
//   Future<PaginatedResponse<Product>> getProducts({
//     Map<String, dynamic>? query,
//     Map<String, dynamic>? headers,
//     bool cacheFirst = true,
//   }) async {
//     if (!await NetworkConnectivity.isConnected) {
//       Logging.error('No internet connection', 'ProductService');
//       throw NetworkException.noInternet();
//     }
//
//     try {
//       Logging.info('Fetching products', 'ProductService');
//       final response = await _client.get(
//         'import_products_api.php',
//         query: query,
//         headers: headers,
//         cacheFirst: cacheFirst,
//       );
//
//       return PaginatedResponse<Product>.fromJson(
//         {
//           'items': response,
//           'current_page': 1,
//           'total_pages': 1,
//           'total_items': response.length
//         },
//         (json) => Product.fromJson(json),
//       );
//     } on ApiException catch (e) {
//       Logging.error('API error: ${e.message}', 'ProductService');
//       throw e;
//     } on NetworkException catch (e) {
//       Logging.error('Network error: ${e.message}', 'ProductService');
//       throw e;
//     } catch (e) {
//       Logging.error('Unexpected error: $e', 'ProductService');
//       throw ApiException(
//         message: 'Unexpected error',
//         code: 'unexpected_error',
//         statusCode: 500,
//       );
//     }
//   }
// }
