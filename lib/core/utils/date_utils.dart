import 'package:intl/intl.dart';

/// Formats a [DateTime] object to a string in the format `dd/MM/yy HH:mm`.
String formatDateTime(DateTime dateTime) {
  final DateFormat formatter = DateFormat('dd/MM/yy HH:mm');
  return formatter.format(dateTime.toLocal());
}

String formatDateTimeFromJson(String datetimestring) {
  // Parse the input string using DateTime.parse (handles ISO 8601)
  DateTime dateTime = DateTime.parse(datetimestring);

  // Format the DateTime in the original time zone
  final DateFormat formatter = DateFormat('dd/MM/yy HH:mm');
  return formatter.format(dateTime.toLocal());
}

String formatDateTimeToDateOnly(String date) {
  final DateFormat formatter = DateFormat('dd/MM/yy');
  return formatter.format(DateTime.parse(date));
}

/// Formats a [DateTime] object to a string in the format `13 Mei 2024`
/// but returns `Hari Ini` if the date is today.
String convertStringAndFormatDateToIndonesian(String date) {
  final DateTime now = DateTime.now();
  final DateTime dateTime = DateTime.parse(date);
  final DateFormat formatter = DateFormat('EEEE, d MMM yyyy', 'id_ID');

  if (dateTime.year == now.year &&
      dateTime.month == now.month &&
      dateTime.day == now.day) {
    return 'Hari ini';
  } else {
    return formatter.format(dateTime);
  }
}

String formatDateTimeToEEEEddMMMMyyyy(DateTime dateTime) {
  final DateFormat formatter = DateFormat('EEEE, d MMMM yyyy', 'id_ID');
  return formatter.format(dateTime);
}

String formatDateTimeToEEEEddMMMMyyyyFromJson(String date) {
  DateTime dateTime = DateTime.parse(date);
  final DateFormat formatter = DateFormat('EEEE, d MMMM yyyy', 'id_ID');
  return formatter.format(dateTime.toLocal());
}

//formart DateTime String to Time only ("2024-05-13T00:00:00" to "00:00")
String formatDateTimeToTime(String date) {
  final DateTime dateTime = DateTime.parse(date);
  return DateFormat.Hm().format(dateTime);
}

// parse DateTime to DateOnly String ("2024-05-13T00:00:00" to "2024-05-13")
String parseDateTimeToDateOnly(DateTime dateTime) {
  return DateFormat('yyyy-MM-dd').format(dateTime);
}

// parse DateTime to DateOnly String ("2024-05-13T00:00:00" to "00:0")
String parseDateTimeToTimeOnly(DateTime dateTime) {
  return DateFormat('HH:mm').format(dateTime);
}

String parseDateTimeToTimeOnlyFromJson(String date) {
  DateTime dateTime = DateTime.parse(date);
  return DateFormat('HH:mm').format(dateTime.toLocal());
}

DateTime parseDateTimeFromJson(String date) => DateTime.parse(date);

String timeAgo(DateTime dateTime) {
  final now = DateTime.now();
  final difference = now.difference(dateTime);

  if (difference.inSeconds < 60) {
    return "beberapa detik yang lalu";
  } else if (difference.inMinutes < 60) {
    return "${difference.inMinutes} menit yang lalu";
  } else if (difference.inHours < 24) {
    return "${difference.inHours} jam yang lalu";
  } else if (difference.inDays < 7) {
    return "${difference.inDays} hari yang lalu";
  } else if (difference.inDays >= 7 && difference.inDays < 30) {
    final weeks = (difference.inDays / 7).floor();
    return "$weeks minggu yang lalu";
  } else {
    return "lebih dari 1 bulan yang lalu";
  }
}

String formatDateTimeToddMMyyyy(DateTime dateTime) {
  final DateFormat formatter = DateFormat('dd-MM-yyyy');
  return formatter.format(dateTime);
}

//get int of how many days between two dates
int getDaysBetween(DateTime startDate, DateTime endDate) {
  final difference = endDate.difference(startDate);
  return difference.inDays;
}
