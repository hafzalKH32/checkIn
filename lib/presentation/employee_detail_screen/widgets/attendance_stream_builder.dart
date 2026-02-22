import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'attendance_loader.dart';
import 'no_attendance_record.dart';
import 'attendance_content.dart';

class AttendanceStreamBuilder extends StatelessWidget {
  final bool isDark;
  final Query<Map<String, dynamic>> attendanceRef; // Changed to Query<Map<String, dynamic>>

  const AttendanceStreamBuilder({
    super.key,
    required this.isDark,
    required this.attendanceRef,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: attendanceRef.snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return AttendanceLoader(isDark: isDark);
        }

        if (snapshot.data!.docs.isEmpty) {
          return NoAttendanceRecord(isDark: isDark);
        }

        final data = snapshot.data!.docs.first.data();
        final checkIn = data["checkIn"] as Timestamp?;
        final checkOut = data["checkOut"] as Timestamp?;

        return AttendanceContent(
          isDark: isDark,
          checkIn: checkIn,
          checkOut: checkOut,
        );
      },
    );
  }
}