import 'package:flutter/material.dart';

import 'collection_report_model.dart';
import 'collection_report_repository.dart';

class CollectionReportProvider extends ChangeNotifier {
  final CollectionReportRepository _repository = CollectionReportRepository();

  List<CollectionReportModel> _reports = [];
  List<CollectionReportModel> get reports => _reports;

  CollectionSummaryModel? _summary;
  CollectionSummaryModel? get summary => _summary;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<void> fetchReports(String deliveryBoyId, String date) async {
    _isLoading = true;
    _error = null;
    _reports = [];
    _summary = null;
    notifyListeners();

    try {
      final response =
          await _repository.fetchCollectionReport(deliveryBoyId, date);
      _reports = response['orders'] ?? [];
      _summary = response['summary'];
    } catch (e) {
      _reports = [];
      _summary = null;
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}
