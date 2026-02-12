import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:muebly/l10n/localization_service.dart';
import 'package:timezone/timezone.dart' as tz;

String formatTime12HourWithTimezone(DateTime? dateTime) {
  final formatter = DateFormat('hh:mm a z');
  return formatter.format(dateTime!.toLocal());
}

String formatDate(DateTime date) {
  final day = _getDayWithSuffix(date.day);
  final month = DateFormat('MMMM').format(date);
  final year = DateFormat('y').format(date);
  return '$day $month, $year';
}

String formatDateShort(DateTime? date) {
  final day = DateFormat('d').format(date!); // Day without suffix
  final month = DateFormat('MMM').format(date); // Shortened month, e.g., "Jan"
  final year = DateFormat('yy').format(date); // Shortened year, e.g., "24"
  return '$day $month $year'; // e.g., "1 Jan 24"
}

bool isSameDay(DateTime date1, DateTime date2) {
  return date1.year == date2.year &&
      date1.month == date2.month &&
      date1.day == date2.day;
}

String _getDayWithSuffix(int day) {
  if (day >= 11 && day <= 13) {
    return '${day}th';
  }
  switch (day % 10) {
    case 1:
      return '${day}st';
    case 2:
      return '${day}nd';
    case 3:
      return '${day}rd';
    default:
      return '${day}th';
  }
}

// Helper function to format duration in hours and minutes from a Duration object
String formatDuration(Duration duration) {
  final hours = duration.inHours;
  final minutes = duration.inMinutes % 60;

  if (hours > 0 && minutes > 0) {
    return '$hours hour${hours > 1 ? 's' : ''} $minutes minute${minutes > 1 ? 's' : ''}';
  } else if (hours > 0) {
    return '$hours hour${hours > 1 ? 's' : ''}';
  } else {
    return '$minutes minute${minutes > 1 ? 's' : ''}';
  }
}

// Helper function to format an integer (minutes) into "xx mins"
String formatDurationInMinutes(int? durationInMinutes) {
  if (durationInMinutes == null) {
    return 'Unknown Duration';
  } else {
    return '$durationInMinutes mins';
  }
}

class DateUtility {
  static String formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date).inDays;

    if (difference == 0) {
      return Localization.today;
    } else if (difference == 1) {
      return Localization.yesterday;
    } else {
      return DateFormat('EEEE, MMM d').format(date);
    }
  }
}

class TimeZoneHelper {
  static String formatTimeToLocalTimeZone(DateTime utcTime) {
    final localTime = utcTime.toLocal();
    final timeFormat = DateFormat('hh:mm a');
    final formattedTime = timeFormat.format(localTime);

    final timeZoneAbbreviation = localTime.timeZoneName;

    return '$formattedTime $timeZoneAbbreviation';
  }

  static String formatTimeToHours(DateTime utcTime) {
    final localTime = utcTime.toLocal();
    final timeFormat = DateFormat('hh:mm a');
    final formattedTime = timeFormat.format(localTime);

    return formattedTime;
  }

  static String formatDateToLocalTimeZone(DateTime utcTime) {
    final localTime = utcTime.toLocal();
    final dateFormat = DateFormat('dd MMM yyyy');
    return dateFormat.format(localTime);
  }

  static String formatTimeOfDayToLocalTimeZone(
    TimeOfDay timeOfDay,
    DateTime classDate,
  ) {
    final dateTime = DateTime(
      classDate.year,
      classDate.month,
      classDate.day,
      timeOfDay.hour,
      timeOfDay.minute,
    );

    final localTime = dateTime.toLocal();
    final timeFormat = DateFormat('hh:mm a');
    final formattedTime = timeFormat.format(localTime);

    final timeZoneAbbreviation = localTime.timeZoneName;

    return '$formattedTime $timeZoneAbbreviation';
  }

  /// Parse UTC time string to DateTime safely
  /// Returns null if parsing fails
  static DateTime? parseUtcStringToDateTime(String? utcString) {
    if (utcString == null || utcString.isEmpty) {
      return null;
    }
    try {
      return DateTime.parse(utcString).toUtc();
    } catch (e) {
      debugPrint('Error parsing UTC string: $e');
      return null;
    }
  }

  /// Format UTC time string in a specific beach timezone
  /// Falls back to device local time if beach timezone is unavailable
  static String formatTimeInBeachTimezone(
    String? utcTimeString,
    String? beachTimezone,
  ) {
    if (utcTimeString == null || utcTimeString.isEmpty) {
      return 'TBD';
    }

    try {
      final utcDateTime = parseUtcStringToDateTime(utcTimeString);
      if (utcDateTime == null) {
        return '--';
      }

      // If no beach timezone, fallback to device local time
      if (beachTimezone == null || beachTimezone.isEmpty) {
        final localTime = utcDateTime.toLocal();
        final timeFormat = DateFormat('hh:mm a');
        return '${timeFormat.format(localTime)} (local time)';
      }

      // Convert UTC to beach timezone using timezone package
      try {
        final location = tz.getLocation(beachTimezone);
        final beachTime = tz.TZDateTime.from(utcDateTime, location);

        final timeFormat = DateFormat('hh:mm a');
        final formattedTime = timeFormat.format(beachTime);
        final tzAbbr = beachTime.timeZoneName;

        return '$formattedTime $tzAbbr';
      } catch (e) {
        // Fallback to device local time if timezone conversion fails
        debugPrint('Error converting to beach timezone: $e');
        final localTime = utcDateTime.toLocal();
        final timeFormat = DateFormat('hh:mm a');
        return '${timeFormat.format(localTime)} (local time)';
      }
    } catch (e) {
      debugPrint('Error formatting time in beach timezone: $e');
      return '--';
    }
  }

  /// Format UTC time string in beach timezone with custom format
  /// Falls back to device local time if beach timezone is unavailable
  static String formatDateTimeInBeachTimezone(
    String? utcTimeString,
    String? beachTimezone,
    String format,
  ) {
    if (utcTimeString == null || utcTimeString.isEmpty) {
      return 'TBD';
    }

    try {
      final utcDateTime = parseUtcStringToDateTime(utcTimeString);
      if (utcDateTime == null) {
        return '--';
      }

      // If no beach timezone, fallback to device local time
      if (beachTimezone == null || beachTimezone.isEmpty) {
        final localTime = utcDateTime.toLocal();
        final formatter = DateFormat(format);
        return '${formatter.format(localTime)} (local time)';
      }

      // Convert UTC to beach timezone
      try {
        final location = tz.getLocation(beachTimezone);
        final beachTime = tz.TZDateTime.from(utcDateTime, location);

        final formatter = DateFormat(format);
        return formatter.format(beachTime);
      } catch (e) {
        // Fallback to device local time if timezone conversion fails
        debugPrint('Error converting to beach timezone: $e');
        final localTime = utcDateTime.toLocal();
        final formatter = DateFormat(format);
        return '${formatter.format(localTime)} (local time)';
      }
    } catch (e) {
      debugPrint('Error formatting datetime in beach timezone: $e');
      return '--';
    }
  }

  /// Get timezone abbreviation for a given IANA timezone identifier
  /// Returns empty string if timezone is not found
  static String getTimezoneAbbreviation(String? timezone) {
    if (timezone == null || timezone.isEmpty) {
      return '';
    }

    try {
      final location = tz.getLocation(timezone);
      final now = tz.TZDateTime.now(location);
      return now.timeZoneName;
    } catch (e) {
      debugPrint('Error getting timezone abbreviation: $e');
      return '';
    }
  }

  /// Format time in beach timezone without timezone abbreviation
  /// Useful for time-only displays
  static String formatTimeOnlyInBeachTimezone(
    String? utcTimeString,
    String? beachTimezone,
  ) {
    if (utcTimeString == null || utcTimeString.isEmpty) {
      return 'TBD';
    }

    try {
      final utcDateTime = parseUtcStringToDateTime(utcTimeString);
      if (utcDateTime == null) {
        return '--';
      }

      // If no beach timezone, fallback to device local time
      if (beachTimezone == null || beachTimezone.isEmpty) {
        final localTime = utcDateTime.toLocal();
        final timeFormat = DateFormat('hh:mm a');
        return timeFormat.format(localTime);
      }

      // Convert UTC to beach timezone
      try {
        final location = tz.getLocation(beachTimezone);
        final beachTime = tz.TZDateTime.from(utcDateTime, location);

        final timeFormat = DateFormat('hh:mm a');
        return timeFormat.format(beachTime);
      } catch (e) {
        // Fallback to device local time if timezone conversion fails
        debugPrint('Error converting to beach timezone: $e');
        final localTime = utcDateTime.toLocal();
        final timeFormat = DateFormat('hh:mm a');
        return timeFormat.format(localTime);
      }
    } catch (e) {
      debugPrint('Error formatting time: $e');
      return '--';
    }
  }

  /// LA timezone identifier constant
  static const String laTimezone = 'America/Los_Angeles';

  /// Format UTC time string in Los Angeles timezone
  /// Always displays in LA time with PT/PST/PDT abbreviation
  static String formatTimeInLATimezone(String? utcTimeString) {
    return formatTimeInBeachTimezone(utcTimeString, laTimezone);
  }

  /// Format UTC time string in LA timezone without abbreviation
  /// Useful for time-only displays
  static String formatTimeOnlyInLATimezone(String? utcTimeString) {
    return formatTimeOnlyInBeachTimezone(utcTimeString, laTimezone);
  }

  /// Format DateTime in LA timezone with abbreviation
  static String formatDateTimeInLATimezone(DateTime? dateTime) {
    if (dateTime == null) return 'TBD';
    return formatTimeInBeachTimezone(
      dateTime.toUtc().toIso8601String(),
      laTimezone,
    );
  }

  /// Format DateTime in LA timezone without abbreviation
  static String formatDateTimeOnlyInLATimezone(DateTime? dateTime) {
    if (dateTime == null) return 'TBD';
    return formatTimeOnlyInBeachTimezone(
      dateTime.toUtc().toIso8601String(),
      laTimezone,
    );
  }

  /// Get LA timezone abbreviation (PT, PST, or PDT)
  static String getLATimezoneAbbreviation() {
    return getTimezoneAbbreviation(laTimezone);
  }

  /// Format date in LA timezone (e.g., "23rd January, 2026")
  static String formatDateInLATimezone(String? utcDateTimeString) {
    if (utcDateTimeString == null || utcDateTimeString.isEmpty) {
      return '--';
    }

    try {
      final utcDateTime = parseUtcStringToDateTime(utcDateTimeString);
      if (utcDateTime == null) {
        return '--';
      }

      final location = tz.getLocation(laTimezone);
      final laTime = tz.TZDateTime.from(utcDateTime, location);

      final day = laTime.day;
      final suffix = _getDayOrdinalSuffix(day);
      final month = DateFormat('MMMM').format(laTime);
      final year = laTime.year;

      return '$day$suffix $month, $year';
    } catch (e) {
      debugPrint('Error formatting date in LA timezone: $e');
      return '--';
    }
  }

  /// Format short date in LA timezone (e.g., "23 Jan 26")
  static String formatShortDateInLATimezone(String? utcDateTimeString) {
    if (utcDateTimeString == null || utcDateTimeString.isEmpty) {
      return '--';
    }

    try {
      final utcDateTime = parseUtcStringToDateTime(utcDateTimeString);
      if (utcDateTime == null) {
        return '--';
      }

      final location = tz.getLocation(laTimezone);
      final laTime = tz.TZDateTime.from(utcDateTime, location);

      return DateFormat('d MMM yy').format(laTime);
    } catch (e) {
      debugPrint('Error formatting short date in LA timezone: $e');
      return '--';
    }
  }

  /// Format date and time in LA timezone (e.g., "23rd January, 2026 at 10:00 AM PST")
  static String formatFullDateTimeInLATimezone(String? utcDateTimeString) {
    if (utcDateTimeString == null || utcDateTimeString.isEmpty) {
      return '--';
    }

    try {
      final utcDateTime = parseUtcStringToDateTime(utcDateTimeString);
      if (utcDateTime == null) {
        return '--';
      }

      final location = tz.getLocation(laTimezone);
      final laTime = tz.TZDateTime.from(utcDateTime, location);

      final day = laTime.day;
      final suffix = _getDayOrdinalSuffix(day);
      final month = DateFormat('MMMM').format(laTime);
      final year = laTime.year;
      final time = DateFormat('hh:mm a').format(laTime);
      final tzAbbr = laTime.timeZoneName;

      return '$day$suffix $month, $year at $time $tzAbbr';
    } catch (e) {
      debugPrint('Error formatting full date/time in LA timezone: $e');
      return '--';
    }
  }

  /// Format simple date as day/month/year in LA timezone
  static String formatSimpleDateInLATimezone(String? utcDateTimeString) {
    if (utcDateTimeString == null || utcDateTimeString.isEmpty) {
      return '--';
    }

    try {
      final utcDateTime = parseUtcStringToDateTime(utcDateTimeString);
      if (utcDateTime == null) {
        return '--';
      }

      final location = tz.getLocation(laTimezone);
      final laTime = tz.TZDateTime.from(utcDateTime, location);

      return '${laTime.day}/${laTime.month}/${laTime.year}';
    } catch (e) {
      debugPrint('Error formatting simple date in LA timezone: $e');
      return '--';
    }
  }

  /// Helper function to get ordinal suffix for a day (1st, 2nd, 3rd, etc.)
  static String _getDayOrdinalSuffix(int day) {
    if (day >= 11 && day <= 13) {
      return 'th';
    }
    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  /// Get current LA time as TZDateTime
  static tz.TZDateTime getCurrentLATime() {
    final location = tz.getLocation(laTimezone);
    return tz.TZDateTime.now(location);
  }

  // ============================================
  // ORDERING HOURS CONFIGURATION
  // ============================================
  // Easily change these values to modify ordering windows

  /// Ordering hours configuration - centralized for easy changes
  static const OrderingHoursConfig orderingConfig = OrderingHoursConfig(
    startHour: 10, // 10 AM LA time - orders can be placed starting at this hour
    cutoffHour: 15, // 3 PM LA time (15:00) - orders cutoff for same day
    endHour: 18, // 6 PM LA time - general end of day reference
  );

  /// Check if currently within ordering hours (between start and cutoff)
  /// Returns true if orders can be placed right now
  static bool isWithinOrderingHours() {
    try {
      final laTime = getCurrentLATime();
      return laTime.hour >= orderingConfig.startHour &&
          laTime.hour < orderingConfig.cutoffHour;
    } catch (e) {
      debugPrint('Error checking ordering hours: $e');
      // If timezone check fails, allow ordering (fail-safe)
      return true;
    }
  }

  /// Check if current LA time is before ordering hours start
  /// When true: Orders will be for today (once ordering opens at 10 AM)
  static bool isBeforeOrderingHours() {
    try {
      final laTime = getCurrentLATime();
      return laTime.hour < orderingConfig.startHour;
    } catch (e) {
      debugPrint('Error checking LA time: $e');
      return false;
    }
  }

  /// Check if current LA time is after the cutoff
  /// When true: Orders can no longer be placed for today
  static bool isAfterOrderingCutoff() {
    try {
      final laTime = getCurrentLATime();
      return laTime.hour >= orderingConfig.cutoffHour;
    } catch (e) {
      debugPrint('Error checking cutoff time: $e');
      return false;
    }
  }

  /// Check if ordering is currently restricted (outside ordering window)
  /// Returns true if either before start OR after cutoff
  static bool isOrderingRestricted() {
    return isBeforeOrderingHours() || isAfterOrderingCutoff();
  }

  /// Get the appropriate restriction message based on current LA time
  /// Returns null if ordering is allowed
  static String? getOrderingRestrictionMessage() {
    try {
      final laTime = getCurrentLATime();
      final tzAbbr = getLATimezoneAbbreviation();

      if (laTime.hour < orderingConfig.startHour) {
        // Before 10 AM - show "available today at 10 AM"
        return 'Orders available today at ${orderingConfig.startTimeFormatted} $tzAbbr, add items to your cart for an exciting beach day!';
      } else if (laTime.hour >= orderingConfig.cutoffHour) {
        // After 3 PM - show "available tomorrow at 10 AM"
        return 'Orders available tomorrow at ${orderingConfig.startTimeFormatted} $tzAbbr, add items to your cart for an exciting beach day tomorrow!';
      }

      // Within ordering hours - no restriction
      return null;
    } catch (e) {
      debugPrint('Error getting restriction message: $e');
      return null;
    }
  }

  /// Get ordering availability status for UI display
  static OrderingAvailability getOrderingAvailability() {
    try {
      final laTime = getCurrentLATime();
      final tzAbbr = getLATimezoneAbbreviation();

      if (laTime.hour < orderingConfig.startHour) {
        return OrderingAvailability(
          isAvailable: false,
          reason: OrderingRestrictionReason.beforeStartTime,
          message:
              'Orders available today at ${orderingConfig.startTimeFormatted} $tzAbbr',
          shortMessage: 'Opens at ${orderingConfig.startTimeFormatted} $tzAbbr',
        );
      } else if (laTime.hour >= orderingConfig.cutoffHour) {
        return OrderingAvailability(
          isAvailable: false,
          reason: OrderingRestrictionReason.afterCutoff,
          message:
              'Orders available tomorrow at ${orderingConfig.startTimeFormatted} $tzAbbr',
          shortMessage:
              'Opens tomorrow at ${orderingConfig.startTimeFormatted}',
        );
      }

      return OrderingAvailability(
        isAvailable: true,
        reason: OrderingRestrictionReason.none,
        message:
            'Order now for delivery between ${orderingConfig.startTimeFormatted} - ${orderingConfig.cutoffTimeFormatted} $tzAbbr',
        shortMessage: 'Order now',
      );
    } catch (e) {
      debugPrint('Error getting ordering availability: $e');
      // Fail-safe: allow ordering
      return const OrderingAvailability(
        isAvailable: true,
        reason: OrderingRestrictionReason.none,
        message: 'Order now',
        shortMessage: 'Order now',
      );
    }
  }
}

/// Configuration class for ordering hours - easily modifiable
class OrderingHoursConfig {
  const OrderingHoursConfig({
    required this.startHour,
    required this.cutoffHour,
    required this.endHour,
  });

  /// Hour when ordering starts (24-hour format, e.g., 10 = 10 AM)
  final int startHour;

  /// Hour when ordering cutoff occurs (24-hour format, e.g., 15 = 3 PM)
  final int cutoffHour;

  /// General end of day reference (24-hour format, e.g., 18 = 6 PM)
  final int endHour;

  /// Get formatted start time (e.g., "10:00 AM")
  String get startTimeFormatted => _formatHour(startHour);

  /// Get formatted cutoff time (e.g., "3:00 PM")
  String get cutoffTimeFormatted => _formatHour(cutoffHour);

  /// Get formatted end time (e.g., "6:00 PM")
  String get endTimeFormatted => _formatHour(endHour);

  /// Get operating hours string (e.g., "10:00 AM - 3:00 PM")
  String get operatingHoursFormatted =>
      '$startTimeFormatted - $cutoffTimeFormatted';

  /// Format hour to AM/PM string
  String _formatHour(int hour) {
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:00 $period';
  }
}

/// Enum for ordering restriction reasons
enum OrderingRestrictionReason {
  none,
  beforeStartTime,
  afterCutoff,
}

/// Data class for ordering availability status
class OrderingAvailability {
  const OrderingAvailability({
    required this.isAvailable,
    required this.reason,
    required this.message,
    required this.shortMessage,
  });
  final bool isAvailable;
  final OrderingRestrictionReason reason;
  final String message;
  final String shortMessage;
}
