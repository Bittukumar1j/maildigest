import 'package:intl/intl.dart';

/// Date formatting utilities
class DateFormatter {
  // Private constructor to prevent instantiation
  DateFormatter._();

  /// Format date as relative time (e.g., "2 hours ago", "Yesterday")
  static String formatRelative(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      final minutes = difference.inMinutes;
      return '$minutes ${minutes == 1 ? 'minute' : 'minutes'} ago';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      return '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks ${weeks == 1 ? 'week' : 'weeks'} ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'} ago';
    }
  }

  /// Format date as short date (e.g., "Jan 15")
  static String formatShortDate(DateTime dateTime) {
    return DateFormat('MMM d').format(dateTime);
  }

  /// Format date as medium date (e.g., "Jan 15, 2024")
  static String formatMediumDate(DateTime dateTime) {
    return DateFormat('MMM d, y').format(dateTime);
  }

  /// Format date as long date (e.g., "January 15, 2024")
  static String formatLongDate(DateTime dateTime) {
    return DateFormat('MMMM d, y').format(dateTime);
  }

  /// Format date as full date (e.g., "Monday, January 15, 2024")
  static String formatFullDate(DateTime dateTime) {
    return DateFormat('EEEE, MMMM d, y').format(dateTime);
  }

  /// Format time (e.g., "2:30 PM")
  static String formatTime(DateTime dateTime) {
    return DateFormat('h:mm a').format(dateTime);
  }

  /// Format time 24-hour (e.g., "14:30")
  static String formatTime24(DateTime dateTime) {
    return DateFormat('HH:mm').format(dateTime);
  }

  /// Format date and time (e.g., "Jan 15, 2:30 PM")
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('MMM d, h:mm a').format(dateTime);
  }

  /// Format date and time with year (e.g., "Jan 15, 2024 2:30 PM")
  static String formatDateTimeWithYear(DateTime dateTime) {
    return DateFormat('MMM d, y h:mm a').format(dateTime);
  }

  /// Format as ISO 8601 (e.g., "2024-01-15T14:30:00.000Z")
  static String formatISO(DateTime dateTime) {
    return dateTime.toIso8601String();
  }

  /// Format for display in lists (smart format based on date)
  static String formatForList(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      // Today - show time
      return formatTime(dateTime);
    } else if (difference.inDays == 1) {
      // Yesterday
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      // This week - show day name
      return DateFormat('EEEE').format(dateTime);
    } else if (dateTime.year == now.year) {
      // This year - show month and day
      return formatShortDate(dateTime);
    } else {
      // Different year - show full date
      return formatMediumDate(dateTime);
    }
  }

  /// Get day of week (e.g., "Monday")
  static String getDayOfWeek(DateTime dateTime) {
    return DateFormat('EEEE').format(dateTime);
  }

  /// Get month name (e.g., "January")
  static String getMonthName(DateTime dateTime) {
    return DateFormat('MMMM').format(dateTime);
  }

  /// Get short month name (e.g., "Jan")
  static String getShortMonthName(DateTime dateTime) {
    return DateFormat('MMM').format(dateTime);
  }

  /// Check if date is today
  static bool isToday(DateTime dateTime) {
    final now = DateTime.now();
    return dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day;
  }

  /// Check if date is yesterday
  static bool isYesterday(DateTime dateTime) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return dateTime.year == yesterday.year &&
        dateTime.month == yesterday.month &&
        dateTime.day == yesterday.day;
  }

  /// Check if date is this week
  static bool isThisWeek(DateTime dateTime) {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    return dateTime.isAfter(startOfWeek) && dateTime.isBefore(endOfWeek);
  }

  /// Check if date is this month
  static bool isThisMonth(DateTime dateTime) {
    final now = DateTime.now();
    return dateTime.year == now.year && dateTime.month == now.month;
  }

  /// Check if date is this year
  static bool isThisYear(DateTime dateTime) {
    final now = DateTime.now();
    return dateTime.year == now.year;
  }

  /// Get time ago in words
  static String timeAgo(DateTime dateTime) {
    return formatRelative(dateTime);
  }

  /// Format duration (e.g., "2h 30m")
  static String formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes.remainder(60)}m';
    } else if (duration.inMinutes > 0) {
      return '${duration.inMinutes}m';
    } else {
      return '${duration.inSeconds}s';
    }
  }

  /// Parse date string to DateTime
  static DateTime? parseDate(String dateString) {
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  /// Format custom pattern
  static String formatCustom(DateTime dateTime, String pattern) {
    return DateFormat(pattern).format(dateTime);
  }
}
