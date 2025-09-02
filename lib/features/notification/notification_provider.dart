import 'package:flutter/material.dart';

import 'notification_model.dart';

class NotificationProvider with ChangeNotifier {
  final List<NotificationModel> _notifications = [];
  int _notificationCount = 0;

  List<NotificationModel> get notifications => _notifications;
  int get notificationCount => _notificationCount;

  void addNotification(NotificationModel notification) {
    _notifications.add(notification);
    _notificationCount = _notifications.where((n) => !n.isRead).length;
    notifyListeners();
  }

  void markNotificationAsRead(String id) {
    final notification = _notifications.firstWhere((n) => n.id == id,
        orElse: () => NotificationModel(
            id: '', title: '', body: '', type: '', timestamp: DateTime.now()));
    if (notification.id.isNotEmpty) {
      notification.markAsRead();
      _notificationCount = _notifications.where((n) => !n.isRead).length;
      notifyListeners();
    }
  }

  void clearNotifications() {
    _notifications.clear();
    _notificationCount = 0;
    notifyListeners();
  }
}
