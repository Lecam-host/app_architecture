/// Base class for all exceptions in the application
class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, {this.code});

  @override
  String toString() => message;
}

/// Exception thrown when network request fails
class NetworkException extends AppException {
  NetworkException([String message = 'Network error occurred'])
    : super(message);
}

/// Exception thrown when server returns an error
class ServerException extends AppException {
  final int? statusCode;

  ServerException(String message, {this.statusCode}) : super(message);
}

/// Exception thrown when cache operation fails
class CacheException extends AppException {
  CacheException([String message = 'Cache error occurred']) : super(message);
}

/// Exception thrown when authentication fails
class AuthenticationException extends AppException {
  AuthenticationException([String message = 'Authentication failed'])
    : super(message);
}

/// Exception thrown when authorization fails
class UnauthorizedException extends AppException {
  UnauthorizedException([String message = 'Unauthorized access'])
    : super(message);
}

/// Exception thrown when requested resource is not found
class NotFoundException extends AppException {
  NotFoundException([String message = 'Resource not found']) : super(message);
}

/// Exception thrown for validation errors
class ValidationException extends AppException {
  ValidationException(String message) : super(message);
}
