import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/theme/app_theme.dart';
import '../../../utilis/date_time_helper.dart';
import 'attendance_date_header.dart';
import 'attendance_card.dart';
import 'working_hours_summary.dart';

class AttendanceContent extends StatelessWidget {
  final bool isDark;
  final Timestamp? checkIn;
  final Timestamp? checkOut;

  const AttendanceContent({
    super.key,
    required this.isDark,
    required this.checkIn,
    required this.checkOut,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AttendanceDateHeader(
          isDark: isDark,
          date: DateTimeHelper.formatDate(checkIn ?? Timestamp.now()),
        ),

        const SizedBox(height: 15),

        AttendanceCard(
          isDark: isDark,
          icon: Icons.login_outlined,
          title: "Check In",
          time: DateTimeHelper.formatTime(checkIn),
          color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
          isChecked: checkIn != null,
        ),

        const SizedBox(height: 12),

        AttendanceCard(
          isDark: isDark,
          icon: Icons.logout_outlined,
          title: "Check Out",
          time: DateTimeHelper.formatTime(checkOut),
          color: isDark ? Colors.purple.shade400 : BlueTheme.secondaryBlue,
          isChecked: checkOut != null,
        ),

        if (checkIn != null && checkOut != null) ...[
          const SizedBox(height: 15),

          WorkingHoursSummary(
            isDark: isDark,
            checkIn: checkIn!,
            checkOut: checkOut!,
          ),
        ],
      ],
    );
  }
}