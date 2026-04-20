// lib/core/extensions/datetime_extensions.dart
import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  String get formatDate => DateFormat('MMM d, yyyy').format(this);
  String get formatTime => DateFormat('hh:mm a').format(this);
  String get formatDateTime => DateFormat('MMM d, yyyy hh:mm a').format(this);
  String get formatShortDate => DateFormat('d MMM').format(this);

  String get timeAgo {
    final now = DateTime.now();
    final diff = now.difference(this);

    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return formatDate;
  }

  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
}

extension NullableDateTimeExtensions on DateTime? {
  String get orEmpty => this?.formatDateTime ?? '--';
  String get timeOrEmpty => this?.formatTime ?? '--';
  String get dateOrEmpty => this?.formatDate ?? '--';
  String get timeAgoOrEmpty => this?.timeAgo ?? '--';
}
