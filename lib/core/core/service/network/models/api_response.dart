// lib/core/network/models/api_response.dart

/// Standard API response wrapper
/// Handles:
/// - Data typing
/// - Status codes
/// - Timestamps
class ApiResponse<T> {
  final T? data;
  final int statusCode;
  final DateTime timestamp;
  final bool success;

  ApiResponse({
    required this.data,
    required this.statusCode,
    DateTime? timestamp,
  })  : timestamp = timestamp ?? DateTime.now(),
        success = statusCode >= 200 && statusCode < 300;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) mapper,
  ) {
    return ApiResponse(
      data: mapper(json['data']),
      statusCode: json['statusCode'] ?? 200,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data,
      'statusCode': statusCode,
      'timestamp': timestamp.toIso8601String(),
      'success': success,
    };
  }
}
