// import 'package:flutter/material.dart';
// import 'package:get_it/get_it.dart';
// import 'package:logger/logger.dart';
//
// import '../data/model/area_model.dart';
// import '../data/repository/areas_repository.dart';
//
// class AreaProvider extends ChangeNotifier {
//   final AreasRepository _areasRepository = GetIt.instance<AreasRepository>();
//   final Logger _logger = Logger();
//
//   List<AreaModel> _areas = [];
//   AreaModel? _selectedArea;
//   bool _isLoading = false;
//   String? _error;
//
//   List<AreaModel> get areas => List.unmodifiable(_areas);
//
//   AreaModel? get selectedArea => _selectedArea;
//
//   bool get isLoading => _isLoading;
//
//   String? get error => _error;
//
//   Future<void> fetchAreas() async {
//     _isLoading = true;
//     _error = null;
//
//     // ✅ Delay first notify to after build phase
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       notifyListeners();
//     });
//
//     try {
//       final fetchedAreas = await _areasRepository.fetchAreas();
//       _areas = fetchedAreas;
//     } catch (e) {
//       _error = e.toString();
//     } finally {
//       _isLoading = false;
//
//       // ✅ Delay end-state notify too
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         notifyListeners();
//       });
//     }
//   }
//
//   void selectArea(AreaModel area) {
//     if (_selectedArea?.areaId != area.areaId) {
//       _selectedArea = area;
//       _logger.d('Selected area: ${area.areaName} (ID: ${area.areaId})');
//       notifyListeners();
//     }
//   }
//
//   void selectAreaById(int areaId) {
//     try {
//       final area = _areas.firstWhere((a) => a.areaId == areaId);
//       selectArea(area);
//     } catch (e) {
//       _logger.e('Could not find area with ID: $areaId');
//     }
//   }
// }
// //
