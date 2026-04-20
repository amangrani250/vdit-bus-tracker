// lib/core/errors/error_handler.dart
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app_exception.dart';

class ErrorHandler {
  ErrorHandler._();

  static AppException handle(dynamic error) {
    if (error is AppException) return error;

    if (error is AuthException) {
      return AppAuthException(
        message: _getAuthErrorMessage(error.message),
        code: error.statusCode?.toString(),
        originalError: error,
      );
    }

    if (error is PostgrestException) {
      return AppDatabaseException(
        message: _getDbErrorMessage(error.message),
        code: error.code,
        originalError: error,
      );
    }

    return AppException(
      message: error?.toString() ?? 'An unexpected error occurred',
      originalError: error,
    );
  }

  static String _getAuthErrorMessage(String message) {
    final lower = message.toLowerCase();
    if (lower.contains('invalid login')) return 'Invalid email or password';
    if (lower.contains('email not confirmed')) {
      return 'Please verify your email first';
    }
    if (lower.contains('user already registered')) {
      return 'Email already in use';
    }
    if (lower.contains('password')) {
      return 'Password must be at least 8 characters';
    }
    if (lower.contains('network')) {
      return 'Network error. Check your connection';
    }
    return message;
  }

  static String _getDbErrorMessage(String message) {
    if (message.contains('duplicate key')) return 'Record already exists';
    if (message.contains('foreign key')) return 'Referenced record not found';
    if (message.contains('not null')) return 'Required field is missing';
    if (message.contains('permission')) return 'You do not have permission';
    return 'Database error occurred';
  }
}
