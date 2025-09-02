class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String
      type; // e.g., 'delivery_status', 'offer', 'order_placed', 'shop_status'
  final DateTime timestamp;
  bool isRead;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.timestamp,
    this.isRead = false,
  });

  void markAsRead() {
    isRead = true;
  }

  factory NotificationModel.fromFirebaseMessage(
      Map<String, dynamic> message, DateTime timestamp) {
    return NotificationModel(
      id: message['notificationId']?.toString() ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      title: message['notification']?['title'] ?? 'No Title',
      body: message['notification']?['body'] ?? 'No Body',
      type: message['type']?.toString() ?? 'general',
      timestamp: timestamp,
    );
  }
}
