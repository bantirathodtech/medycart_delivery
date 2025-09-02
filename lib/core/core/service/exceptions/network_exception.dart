import 'exceptions.dart';

/// Network-related exceptions
class NetworkException extends AppException {
  NetworkException({
    required String message,
    required String code,
    int? statusCode,
  }) : super(message: message, code: code, statusCode: statusCode);

  factory NetworkException.noInternet() => NetworkException(
        message: 'No internet connection',
        code: 'no_internet',
        statusCode: 503,
      );
}
