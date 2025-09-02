import 'package:flutter/material.dart';

import 'order_details_model.dart';
import 'order_details_repository.dart';

class OrderDetailsProvider extends ChangeNotifier {
  final OrderDetailsRepository _repository = OrderDetailsRepository();

  List<OrderDetailsModel> _orderItems = [];
  List<OrderDetailsModel> get orderItems => _orderItems;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  Future<void> fetchOrderDetails(String orderId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _orderItems = await _repository.fetchOrderDetails(orderId);
    } catch (e) {
      _orderItems = [];
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void clear() {
    _orderItems = [];
    _error = null;
    _isLoading = false;
    notifyListeners();
  }
}
