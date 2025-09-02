import 'exceptions.dart';

/// Input validation exceptions
class ValidationException extends AppException {
  final String field;

  ValidationException({
    required this.field,
    required String message,
    String code = 'validation_error',
  }) : super(message: message, code: code);

  @override
  String toString() => '$field: $message';
}
