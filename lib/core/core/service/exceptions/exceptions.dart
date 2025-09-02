/// Base application exception
abstract class AppException implements Exception {
  final String message;
  final String code;
  final int? statusCode;
  final DateTime timestamp;

  AppException({
    required this.message,
    required this.code,
    this.statusCode,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  @override
  String toString() => '$code: $message';
}
