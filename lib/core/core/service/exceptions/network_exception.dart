import 'exceptions.dart';

/// Network-related exceptions
class NetworkException extends AppException {
  NetworkException({
    required super.message,
    required super.code,
    super.statusCode,
  });

  factory NetworkException.noInternet() => NetworkException(
        message: 'No internet connection',
        code: 'no_internet',
        statusCode: 503,
      );
}
