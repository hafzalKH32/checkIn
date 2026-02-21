// lib/screens/attendance_screen.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';

import 'dart:async';

import '../core/theme/theme_provider.dart';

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

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:${time.second.toString().padLeft(2, '0')}';
  }

  String _formatDate(DateTime date) {
    final weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

    return '${weekdays[date.weekday - 1]}, ${date.day} ${months[date.month - 1]} ${date.year}';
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
            return Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                    isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue
                ),
              ),
            );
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
                      // Date & Time Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF16213E) : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isDark
                                ? Colors.purple.shade700.withOpacity(0.3)
                                : BlueTheme.primaryBlue.withOpacity(0.1),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue).withOpacity(0.05),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Icon(
                                    Icons.calendar_today,
                                    color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _formatDate(_currentTime),
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: isDark ? Colors.white : BlueTheme.darkBlue,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _formatTime(_currentTime),
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: isCheckedIn
                                    ? Colors.green.withOpacity(0.1)
                                    : Colors.orange.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: isCheckedIn ? Colors.green : Colors.orange,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    isCheckedIn ? 'Active' : 'Inactive',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: isCheckedIn ? Colors.green : Colors.orange,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Status Card
                      AnimatedContainer(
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
                              color: (isCheckedIn
                                  ? (isDark ? Colors.purple.shade700 : BlueTheme.primaryBlue)
                                  : (isDark ? const Color(0xFF16213E) : BlueTheme.darkBlue))
                                  .withOpacity(0.3),
                              blurRadius: 30,
                              spreadRadius: 0,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Animated Icon
                            TweenAnimationBuilder(
                              tween: Tween<double>(begin: 0.8, end: 1.0),
                              duration: const Duration(milliseconds: 1000),
                              curve: Curves.easeInOut,
                              builder: (context, double scale, child) {
                                return Transform.scale(
                                  scale: scale,
                                  child: Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white.withOpacity(0.2),
                                    ),
                                    child: Icon(
                                      isCheckedIn
                                          ? Icons.check_circle_outline
                                          : Icons.access_time_outlined,
                                      size: 60,
                                      color: Colors.white,
                                    ),
                                  ),
                                );
                              },
                            ),

                            const SizedBox(height: 20),

                            // Status Text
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

                            // Status Message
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
                              Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.timer_outlined,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Working since: ${_formatTime(lastCheckIn.toDate())}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Quick Actions Section
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF16213E) : Colors.white,
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue).withOpacity(0.08),
                              blurRadius: 20,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    Icons.flash_on_rounded,
                                    color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  'Quick Actions',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? Colors.white : BlueTheme.darkBlue,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            // Check In Button
                            _buildElegantActionButton(
                              isDark,
                              label: 'Check In',
                              icon: Icons.login_outlined,
                              isEnabled: !isCheckedIn,
                              enabledColor: isDark ? Colors.purple.shade400 : BlueTheme.primaryBlue,
                              disabledColor: isDark ? Colors.grey.shade700 : Colors.grey.shade400,
                              onPressed: () async {
                                await employeeRef.collection("attendance").add({
                                  "checkIn": FieldValue.serverTimestamp(),
                                  "checkOut": null,
                                  "date": FieldValue.serverTimestamp(),
                                });
                                await employeeRef.update({
                                  "isCheckedIn": true,
                                  "lastCheckIn": FieldValue.serverTimestamp(),
                                });
                              },
                            ),

                            const SizedBox(height: 12),

                            // Check Out Button
                            _buildElegantActionButton(
                              isDark,
                              label: 'Check Out',
                              icon: Icons.logout_outlined,
                              isEnabled: isCheckedIn,
                              enabledColor: isDark ? Colors.purple.shade400 : BlueTheme.primaryBlue,
                              disabledColor: isDark ? Colors.grey.shade700 : Colors.grey.shade400,
                              onPressed: () async {
                                final query = await employeeRef
                                    .collection("attendance")
                                    .where("checkOut", isEqualTo: null)
                                    .limit(1)
                                    .get();

                                if (query.docs.isNotEmpty) {
                                  await query.docs.first.reference.update({
                                    "checkOut": FieldValue.serverTimestamp(),
                                  });
                                }
                                await employeeRef.update({
                                  "isCheckedIn": false,
                                  "lastCheckOut": FieldValue.serverTimestamp(),
                                });
                              },
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Quick Stats Section
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              isDark,
                              'This Week',
                              '42h',
                              Icons.weekend,
                              isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: _buildStatCard(
                              isDark,
                              'This Month',
                              '168h',
                              Icons.calendar_month,
                              isDark ? Colors.purple.shade400 : BlueTheme.secondaryBlue,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // View History Link
                      Center(
                        child: TextButton(
                          onPressed: () {
                            // Navigate to history screen
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'View Attendance History',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 16,
                                color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                              ),
                            ],
                          ),
                        ),
                      ),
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

  Widget _buildStatCard(bool isDark, String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF16213E) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildElegantActionButton(
      bool isDark, {
        required String label,
        required IconData icon,
        required bool isEnabled,
        required Color enabledColor,
        required Color disabledColor,
        required VoidCallback onPressed,
      }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        color: isEnabled ? enabledColor : disabledColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: isEnabled
            ? [
          BoxShadow(
            color: enabledColor.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isEnabled ? onPressed : null,
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: (isEnabled ? Colors.white : Colors.grey.shade600).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: isEnabled ? Colors.white : Colors.grey.shade500,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      color: isEnabled ? Colors.white : Colors.grey.shade500,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_rounded,
                  color: isEnabled ? Colors.white : Colors.grey.shade500,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}