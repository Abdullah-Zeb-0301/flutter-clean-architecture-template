import 'package:intl/intl.dart';

extension TimeFormatExtension on String {
  String toTimeAgo() {
    try {
      final dateTime = DateTime.parse(this);
      final now = DateTime.now();
      final difference = now.difference(dateTime);

      if (difference.inSeconds < 60) {
        return 'Just now';
      } else if (difference.inMinutes < 60) {
        return '${difference.inMinutes}m ago';
      } else if (difference.inHours < 24) {
        return '${difference.inHours}h ago';
      } else if (difference.inDays < 2) {
        return 'Yesterday';
      } else if (difference.inDays < 7) {
        return DateFormat('EEEE').format(dateTime); // Returns day name
      } else if (dateTime.year == now.year) {
        return DateFormat('d MMM').format(dateTime); // e.g. "15 Jun"
      } else {
        return DateFormat('d MMM yyyy').format(dateTime); // e.g. "15 Jun 2022"
      }
    } catch (e) {
      return this; // Return original string if parsing fails
    }
  }

  /// Parses a time string like "05:23 PM" and extracts the hour in 24-hour format
  ///
  /// Returns: Hour (0-23), or null if parsing fails
  int? toHour24() {
    try {
      // Try parsing as "hh:mm a" format (e.g., "05:23 PM")
      final timeFormat = DateFormat('hh:mm a');
      final parsedTime = timeFormat.parse(this);
      return parsedTime.hour;
    } catch (e) {
      try {
        // Try parsing as ISO datetime
        final dateTime = DateTime.parse(this);
        return dateTime.hour;
      } catch (e) {
        return null;
      }
    }
  }

  /// Parses a time string and returns just the hour portion formatted for display
  /// e.g., "05:23 PM" -> "5 PM"
  String toHourDisplay() {
    try {
      final hour = toHour24();
      if (hour == null) return this;

      final isPm = hour >= 12;
      final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
      return '$displayHour ${isPm ? 'PM' : 'AM'}';
    } catch (e) {
      return this;
    }
  }

  /// Formats a "hh:mm a" time string to a cleaner display format
  /// e.g., "05:23 PM" -> "5:23 PM"
  String toCleanTimeDisplay() {
    try {
      final timeFormat = DateFormat('hh:mm a');
      final parsedTime = timeFormat.parse(this);
      return DateFormat('h:mm a').format(parsedTime);
    } catch (e) {
      return this;
    }
  }
}
