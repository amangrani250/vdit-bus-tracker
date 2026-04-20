// lib/core/extensions/string_extensions.dart

extension StringExtensions on String {
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  String get titleCase {
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  bool get isValidEmail {
    return RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(this);
  }

  bool get isValidPhone {
    return RegExp(r'^\+?[0-9]{10,13}$').hasMatch(this);
  }

  bool get isValidPassword {
    return length >= 8;
  }

  String get roleDisplayName {
    switch (this) {
      case 'admin':
        return 'Administrator';
      case 'driver':
        return 'Bus Driver';
      case 'student':
        return 'Student';
      default:
        return titleCase;
    }
  }

  String get tripStatusDisplay {
    switch (this) {
      case 'not_started':
        return 'Not Started';
      case 'active':
        return 'On Route';
      case 'completed':
        return 'Completed';
      default:
        return titleCase;
    }
  }

  String get initials {
    final parts = trim().split(' ');
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts.last[0]}'.toUpperCase();
  }
}

extension NullableStringExtensions on String? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;
  String get orEmpty => this ?? '';
}
