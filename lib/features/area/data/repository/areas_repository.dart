// import 'package:get_it/get_it.dart';
//
// import '../../../../core/api/endpoints/api_endpoints.dart';
// import '../../../../core/api/service/api_service.dart';
// import '../model/area_model.dart';
//
// class AreasRepository {
//   final ApiService _apiService = GetIt.instance<ApiService>();
//
//   /// Fetches all active areas from API
//   Future<List<AreaModel>> fetchAreas() async {
//     // 1. Get parsed response from ApiService
//     final response = await _apiService.get(ApiEndpoints.areasApi);
//
//     // 2. Convert to domain models
//     return (response as List)
//         .map((json) => AreaModel.fromJson(json))
//         .where((area) => area.isActive)
//         .toList();
//   }
//
//   /// Finds area by ID (returns null if not found)
//   Future<AreaModel?> getAreaById(int areaId) async {
//     try {
//       final areas = await fetchAreas();
//       return areas.firstWhere((area) => area.areaId == areaId);
//     } catch (_) {
//       return null;
//     }
//   }
// }
//
// // import 'package:get_it/get_it.dart';
// //
// // import '../../../../../../core/api/endpoints/api_endpoints.dart';
// // import '../../../../../../core/api/service/api_service.dart';
// // import '../model/area_model.dart';
// //
// // class AreasRepository {
// //   final ApiService _apiService = GetIt.instance<ApiService>();
// //
// //   Future<List<AreaModel>> fetchActiveAreas() async {
// //     try {
// //       final response = await _apiService.get(ApiEndpoints.areasApi);
// //
// //       // Handle case where response is a JSON string that needs parsing
// //       if (response is String) {
// //         try {
// //           final parsedResponse = _apiService.parseJsonString(response);
// //           if (parsedResponse is List) {
// //             return _processAreaList(parsedResponse);
// //           }
// //           throw FormatException(
// //               'Expected List but got ${parsedResponse.runtimeType}');
// //         } catch (e) {
// //           throw FormatException('Failed to parse areas response: $e');
// //         }
// //       }
// //
// //       // Handle case where response is already a List
// //       if (response is List) {
// //         return _processAreaList(response);
// //       }
// //
// //       throw FormatException(
// //           'Unexpected response type: ${response.runtimeType}');
// //     } catch (e) {
// //       rethrow;
// //     }
// //   }
// //
// //   List<AreaModel> _processAreaList(List<dynamic> areaList) {
// //     final areas = <AreaModel>[];
// //     for (var item in areaList) {
// //       try {
// //         if (item is Map<String, dynamic>) {
// //           final area = AreaModel.fromJson(item);
// //           if (area.isActive) {
// //             areas.add(area);
// //           }
// //         }
// //       } catch (e) {
// //         // Skip malformed area items
// //         continue;
// //       }
// //     }
// //
// //     if (areas.isEmpty) {
// //       throw Exception('No delivery areas available at this time');
// //     }
// //
// //     return areas;
// //   }
// //
// //   Future<AreaModel?> getAreaById(int areaId) async {
// //     try {
// //       final areas = await fetchActiveAreas();
// //       return areas.firstWhere(
// //         (area) => area.area
