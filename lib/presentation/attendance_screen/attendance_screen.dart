import 'package:Checkby/presentation/attendance_screen/widgets/date_time_card.dart';
import 'package:Checkby/presentation/attendance_screen/widgets/history_link.dart';
import 'package:Checkby/presentation/attendance_screen/widgets/quick_action_section.dart';
import 'package:Checkby/presentation/attendance_screen/widgets/stats_row.dart';
import 'package:Checkby/presentation/attendance_screen/widgets/status_card.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import 'dart:async';
import '../../core/theme/theme_provider.dart';

import '../employee_detail_screen/widgets/attendance_loader.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  late Timer _timer;
  DateTime _currentTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    final user = FirebaseAuth.instance.currentUser!;
    final employeeRef = FirebaseFirestore.instance
        .collection("employees")
        .doc(user.uid);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: StreamBuilder<DocumentSnapshot>(
        stream: employeeRef.snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return AttendanceLoader(isDark: isDark);
          }

          final data = snapshot.data!.data() as Map<String, dynamic>;
          final isCheckedIn = data["isCheckedIn"] ?? false;
          final lastCheckIn = data["lastCheckIn"] as Timestamp?;

          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: isDark
                    ? [const Color(0xFF16213E), const Color(0xFF0F3460)]
                    : [BlueTheme.backgroundBlue, Colors.white],
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DateTimeCard(
                        isDark: isDark,
                        currentTime: _currentTime,
                        isCheckedIn: isCheckedIn,
                      ),

                      const SizedBox(height: 25),

                      StatusCard(
                        isDark: isDark,
                        isCheckedIn: isCheckedIn,
                        lastCheckIn: lastCheckIn,
                        formatTime: _formatTime,
                      ),

                      const SizedBox(height: 25),

                      QuickActionsSection(
                        isDark: isDark,
                        isCheckedIn: isCheckedIn,
                        employeeRef: employeeRef,
                      ),

                      const SizedBox(height: 25),
                      StatsRow(isDark: isDark),

                      const SizedBox(height: 20),

                      HistoryLink(isDark: isDark),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:${time.second.toString().padLeft(2, '0')}';
  }
}
