// lib/screens/employee_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_provider.dart';


class EmployeeDetailScreen extends StatelessWidget {
  final String id;
  final String name;
  final String role;

  const EmployeeDetailScreen({
    super.key,
    required this.id,
    required this.name,
    required this.role,
  });

  String formatTime(Timestamp? timestamp) {
    if (timestamp == null) return "--:--";
    final date = timestamp.toDate();
    return DateFormat('hh:mm a').format(date);
  }

  String formatDate(Timestamp? timestamp) {
    if (timestamp == null) return "No date";
    final date = timestamp.toDate();
    return DateFormat('EEEE, MMMM d, yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    final attendanceRef = FirebaseFirestore.instance
        .collection("employees")
        .doc(id)
        .collection("attendance")
        .orderBy("checkIn", descending: true)
        .limit(1);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [const Color(0xFF16213E), const Color(0xFF0F3460)]
                : [BlueTheme.backgroundBlue, Colors.white],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            // Elegant Sliver App Bar
            SliverAppBar(
              expandedHeight: 200,
              floating: false,
              pinned: true,
              backgroundColor: isDark ? const Color(0xFF16213E) : BlueTheme.primaryBlue,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Background Gradient
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: isDark
                              ? [const Color(0xFF16213E), const Color(0xFF0F3460), Colors.purple.shade900]
                              : [BlueTheme.primaryBlue, BlueTheme.secondaryBlue, BlueTheme.darkBlue],
                        ),
                      ),
                    ),

                    // Decorative Circles
                    Positioned(
                      right: -50,
                      top: -50,
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                    ),
                    Positioned(
                      left: -30,
                      bottom: -30,
                      child: Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                    ),

                    // Profile Info Overlay
                    Positioned(
                      bottom: 40,
                      left: 20,
                      right: 20,
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.white.withOpacity(0.3),
                                  blurRadius: 15,
                                ),
                              ],
                            ),
                            child: CircleAvatar(
                              radius: 35,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.person,
                                size: 40,
                                color: isDark ? Colors.purple.shade400 : BlueTheme.primaryBlue,
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    role,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Content
            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Quick Stats Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildQuickStatCard(
                          isDark,
                          "Total Days",
                          "24",
                          Icons.calendar_today,
                          isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickStatCard(
                          isDark,
                          "Present",
                          "18",
                          Icons.check_circle,
                          Colors.green,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickStatCard(
                          isDark,
                          "Absent",
                          "6",
                          Icons.cancel,
                          Colors.orange,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Today's Attendance Section
                  Row(
                    children: [
                      Icon(
                        Icons.today_outlined,
                        color: isDark ? Colors.white : BlueTheme.primaryBlue,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Today's Attendance",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : BlueTheme.darkBlue,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // Attendance Stream
                  StreamBuilder<QuerySnapshot>(
                    stream: attendanceRef.snapshots(),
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

                      if (snapshot.data!.docs.isEmpty) {
                        return Container(
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF16213E) : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue).withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.timer_off_outlined,
                                size: 50,
                                color: isDark ? Colors.grey.shade500 : Colors.grey.shade400,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "No attendance record for today",
                                style: TextStyle(
                                  color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      final data = snapshot.data!.docs.first.data() as Map<String, dynamic>;
                      final checkIn = data["checkIn"] as Timestamp?;
                      final checkOut = data["checkOut"] as Timestamp?;

                      return Column(
                        children: [
                          // Date Header
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: isDark
                                    ? [Colors.purple.shade900.withOpacity(0.2), Colors.purple.shade800.withOpacity(0.2)]
                                    : [BlueTheme.primaryBlue.withOpacity(0.1), BlueTheme.secondaryBlue.withOpacity(0.1)],
                              ),
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: isDark ? Colors.purple.shade700.withOpacity(0.3) : BlueTheme.primaryBlue.withOpacity(0.2),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.calendar_month,
                                  color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  formatDate(checkIn ?? Timestamp.now()),
                                  style: TextStyle(
                                    color: isDark ? Colors.white : BlueTheme.darkBlue,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 15),

                          // Check In Card
                          _buildAttendanceCard(
                            isDark,
                            icon: Icons.login_outlined,
                            title: "Check In",
                            time: formatTime(checkIn),
                            color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                            isChecked: checkIn != null,
                          ),

                          const SizedBox(height: 12),

                          // Check Out Card
                          _buildAttendanceCard(
                            isDark,
                            icon: Icons.logout_outlined,
                            title: "Check Out",
                            time: formatTime(checkOut),
                            color: isDark ? Colors.purple.shade400 : BlueTheme.secondaryBlue,
                            isChecked: checkOut != null,
                          ),

                          if (checkIn != null && checkOut != null) ...[
                            const SizedBox(height: 15),

                            // Working Hours Summary
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: isDark ? const Color(0xFF16213E) : Colors.white,
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue).withOpacity(0.05),
                                    blurRadius: 10,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Total Working Hours",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: isDark ? Colors.white : BlueTheme.darkBlue,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      _calculateHours(checkIn, checkOut),
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  // Contact Information
                  Row(
                    children: [
                      Icon(
                        Icons.contact_mail_outlined,
                        color: isDark ? Colors.white : BlueTheme.primaryBlue,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Contact Information",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : BlueTheme.darkBlue,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // Email
                  _buildContactTile(
                    isDark,
                    icon: Icons.email_outlined,
                    label: "Email",
                    value: "employee@company.com",
                    color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                  ),

                  // Phone
                  _buildContactTile(
                    isDark,
                    icon: Icons.phone_outlined,
                    label: "Phone",
                    value: "+1 (555) 123-4567",
                    color: isDark ? Colors.purple.shade400 : BlueTheme.secondaryBlue,
                  ),

                  const SizedBox(height: 20),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _calculateHours(Timestamp checkIn, Timestamp checkOut) {
    final duration = checkOut.toDate().difference(checkIn.toDate());
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    return '$hours h $minutes m';
  }

  Widget _buildQuickStatCard(
      bool isDark,
      String label,
      String value,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF16213E) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceCard(
      bool isDark, {
        required IconData icon,
        required String title,
        required String time,
        required Color color,
        required bool isChecked,
      }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF16213E) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : BlueTheme.darkBlue,
                  ),
                ),
              ],
            ),
          ),
          if (isChecked)
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                color: Colors.green,
                size: 16,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildContactTile(
      bool isDark, {
        required IconData icon,
        required String label,
        required String value,
        required Color color,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF16213E) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 16),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.white : BlueTheme.darkBlue,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}