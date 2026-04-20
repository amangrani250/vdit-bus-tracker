// lib/core/errors/app_exception.dart

class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  const AppException({
    required this.message,
    this.code,
    this.originalError,
  });

  @override
  String toString() => 'AppException: $message (code: $code)';
}

class AppNetworkException extends AppException {
  const AppNetworkException({
    super.message = 'No internet connection',
    super.code,
    super.originalError,
  });
}

class AppAuthException extends AppException {
  const AppAuthException({
    required super.message,
    super.code,
    super.originalError,
  });
}

class AppLocationException extends AppException {
  const AppLocationException({
    required super.message,
    super.code,
    super.originalError,
  });
}

class AppDatabaseException extends AppException {
  const AppDatabaseException({
    required super.message,
    super.code,
    super.originalError,
  });
}

class AppPermissionException extends AppException {
  const AppPermissionException({
    required super.message,
    super.code,
    super.originalError,
  });
}

class AppValidationException extends AppException {
  const AppValidationException({
    required super.message,
    super.code,
    super.originalError,
  });
}
