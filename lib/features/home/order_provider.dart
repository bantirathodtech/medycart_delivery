import 'package:flutter/material.dart';

import 'order_model.dart';
import 'order_repository.dart';

class OrderProvider extends ChangeNotifier {
  final OrderRepository _orderRepo = OrderRepository();
  List<OrderModel> _orders = [];
  List<OrderModel> get orders => _orders;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // CHANGED: Start with isOn = false (OFF position)
  bool _isOn = false;
  bool get isOn => _isOn;

  String? _error;
  String? get error => _error;

  Future<void> fetchOrders(String deliveryBoyId) async {
    if (!_isOn) {
      _orders = [];
      notifyListeners();
      return;
    }
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _orders = await _orderRepo.fetchAssignedOrders(deliveryBoyId);
    } catch (e) {
      _orders = [];
      _error = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }

  void toggleSwitch(bool value, String deliveryBoyId) {
    _isOn = value;
    if (_isOn) {
      fetchOrders(deliveryBoyId);
    } else {
      _orders = [];
      notifyListeners();
    }
  }
}
