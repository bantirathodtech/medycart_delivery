import 'package:flutter/material.dart';

import 'delivery_payment_repository.dart';

class DeliveryPaymentProvider extends ChangeNotifier {
  final DeliveryPaymentRepository _repository = DeliveryPaymentRepository();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  bool _isSuccess = false;
  bool get isSuccess => _isSuccess;

  Future<void> payAndDeliver(String orderId, double payingAmount) async {
    _isLoading = true;
    _error = null;
    _isSuccess = false;
    notifyListeners();

    try {
      await _repository.markDeliveredAndPaid(orderId, payingAmount);
      _isSuccess = true;
    } catch (e) {
      _error = e.toString();
      _isSuccess = false;
    }

    _isLoading = false;
    notifyListeners();
  }

  void reset() {
    _error = null;
    _isSuccess = false;
    _isLoading = false;
    notifyListeners();
  }
}
