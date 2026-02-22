import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class DateTimeHelper {
  static String formatTime(Timestamp? timestamp) {
    if (timestamp == null) return "--:--";
    final date = timestamp.toDate();
    return DateFormat('hh:mm a').format(date);
  }

  static String formatDate(Timestamp? timestamp) {
    if (timestamp == null) return "No date";
    final date = timestamp.toDate();
    return DateFormat('EEEE, MMMM d, yyyy').format(date);
  }

  static String calculateHours(Timestamp checkIn, Timestamp checkOut) {
    final duration = checkOut.toDate().difference(checkIn.toDate());
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    return '$hours h $minutes m';
  }

  static String formatTimeOfDay(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:${time.second.toString().padLeft(2, '0')}';
  }

  static String formatDateForDisplay(DateTime date) {
    final weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

    return '${weekdays[date.weekday - 1]}, ${date.day} ${months[date.month - 1]} ${date.year}';
  }
}