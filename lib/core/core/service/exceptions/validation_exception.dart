import 'exceptions.dart';

/// Input validation exceptions
class ValidationException extends AppException {
  final String field;

  ValidationException({
    required this.field,
    required super.message,
    super.code = 'validation_error',
  });

  @override
  String toString() => '$field: $message';
}
