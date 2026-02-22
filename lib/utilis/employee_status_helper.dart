import 'package:cloud_firestore/cloud_firestore.dart';

class EmployeeStatsHelper {
  static String getActiveCount(List<QueryDocumentSnapshot> employees) {
    int count = 0;
    for (var doc in employees) {
      final data = doc.data() as Map<String, dynamic>;
      if (data["isCheckedIn"] == true) count++;
    }
    return count.toString();
  }

  static String getInactiveCount(List<QueryDocumentSnapshot> employees) {
    int count = 0;
    for (var doc in employees) {
      final data = doc.data() as Map<String, dynamic>;
      if (data["isCheckedIn"] != true) count++;
    }
    return count.toString();
  }
}