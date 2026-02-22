import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/theme/app_theme.dart';
import 'animated_status_icon.dart';
import 'working_since_badge.dart';

class StatusCard extends StatelessWidget {
  final bool isDark;
  final bool isCheckedIn;
  final Timestamp? lastCheckIn;
  final String Function(DateTime) formatTime;

  const StatusCard({
    super.key,
    required this.isDark,
    required this.isCheckedIn,
    required this.lastCheckIn,
    required this.formatTime,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isCheckedIn
              ? isDark
                    ? [Colors.purple.shade700, Colors.purple.shade900]
                    : [BlueTheme.primaryBlue, BlueTheme.secondaryBlue]
              : isDark
              ? [const Color(0xFF16213E), const Color(0xFF0F3460)]
              : [BlueTheme.darkBlue, BlueTheme.primaryBlue],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color:
                (isCheckedIn
                        ? (isDark
                              ? Colors.purple.shade700
                              : BlueTheme.primaryBlue)
                        : (isDark
                              ? const Color(0xFF16213E)
                              : BlueTheme.darkBlue))
                    .withOpacity(0.3),
            blurRadius: 30,
            spreadRadius: 0,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        children: [
          AnimatedStatusIcon(isCheckedIn: isCheckedIn),

          const SizedBox(height: 20),

          Text(
            isCheckedIn ? 'Checked In' : 'Not Checked In',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            isCheckedIn
                ? 'You are currently on duty'
                : 'Start your work day by checking in',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
              letterSpacing: 0.3,
            ),
          ),

          if (isCheckedIn && lastCheckIn != null) ...[
            const SizedBox(height: 20),
            WorkingSinceBadge(
              lastCheckIn: lastCheckIn!,
              formatTime: formatTime,
            ),
          ],
        ],
      ),
    );
  }
}
