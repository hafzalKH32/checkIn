// lib/screens/admin_dashboard.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_provider.dart';


class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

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
        child: SafeArea(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection("employees").snapshots(),
            builder: (context, snapshot) {
              // Calculate stats
              int total = 0;
              int active = 0;
              int inactive = 0;
              int late = 0;

              if (snapshot.hasData) {
                final employees = snapshot.data!.docs;
                total = employees.length;

                for (var doc in employees) {
                  final data = doc.data() as Map<String, dynamic>;
                  if (data["isCheckedIn"] == true) {
                    active++;
                  } else {
                    inactive++;
                  }
                }
              }

              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header with Greeting and Date
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Dashboard",
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : BlueTheme.darkBlue,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _getCurrentDate(),
                                style: TextStyle(
                                  fontSize: 14,
                                  color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isDark ? const Color(0xFF16213E) : Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: (isDark ? Colors.white : BlueTheme.primaryBlue).withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.notifications_outlined,
                              color: isDark ? Colors.white : BlueTheme.primaryBlue,
                              size: 24,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      // Welcome Card with Gradient
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: isDark
                                ? [const Color(0xFF16213E), const Color(0xFF0F3460), Colors.purple.shade900]
                                : [BlueTheme.primaryBlue, BlueTheme.secondaryBlue, BlueTheme.darkBlue],
                          ),
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: (isDark ? Colors.purple.shade900 : BlueTheme.primaryBlue).withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Welcome back, Admin! 👋",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "Track your team's attendance and performance",
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.9),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Icon(
                                Icons.analytics_outlined,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Statistics Title
                      Row(
                        children: [
                          Icon(
                            Icons.bar_chart_rounded,
                            color: isDark ? Colors.white : BlueTheme.primaryBlue,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Employee Statistics",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : BlueTheme.darkBlue,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      // Stats Cards Grid
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                        childAspectRatio: 1.2,
                        children: [
                          _buildEnhancedStatCard(
                            isDark,
                            title: "Total Employees",
                            value: total.toString(),
                            icon: Icons.people_alt_outlined,
                            gradientColors: isDark
                                ? [Colors.purple.shade400, Colors.purple.shade600]
                                : [BlueTheme.primaryBlue, BlueTheme.secondaryBlue],
                            percentage: "+12%",
                          ),
                          _buildEnhancedStatCard(
                            isDark,
                            title: "Active Now",
                            value: active.toString(),
                            icon: Icons.check_circle_outline,
                            gradientColors: [Colors.green, Colors.green.shade300],
                            percentage: "$active active",
                          ),
                          _buildEnhancedStatCard(
                            isDark,
                            title: "Inactive",
                            value: inactive.toString(),
                            icon: Icons.pause_circle_outline,
                            gradientColors: [Colors.orange, Colors.orange.shade300],
                            percentage: "$inactive offline",
                          ),
                          _buildEnhancedStatCard(
                            isDark,
                            title: "Late Today",
                            value: late.toString(),
                            icon: Icons.warning_amber_outlined,
                            gradientColors: [Colors.red, Colors.red.shade300],
                            percentage: "Need attention",
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      // Recent Activity Section
                      Row(
                        children: [
                          Icon(
                            Icons.history_outlined,
                            color: isDark ? Colors.white : BlueTheme.primaryBlue,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Recent Activity",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : BlueTheme.darkBlue,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      // Activity List
                      _buildActivityTile(
                        isDark,
                        icon: Icons.login_outlined,
                        title: "John Doe checked in",
                        time: "2 minutes ago",
                        color: Colors.green,
                      ),
                      _buildActivityTile(
                        isDark,
                        icon: Icons.logout_outlined,
                        title: "Sarah Smith checked out",
                        time: "15 minutes ago",
                        color: Colors.orange,
                      ),
                      _buildActivityTile(
                        isDark,
                        icon: Icons.person_add_outlined,
                        title: "New employee added",
                        time: "1 hour ago",
                        color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                      ),
                      _buildActivityTile(
                        isDark,
                        icon: Icons.edit_calendar_outlined,
                        title: "Schedule updated",
                        time: "3 hours ago",
                        color: Colors.purple,
                      ),

                      const SizedBox(height: 25),

                      // Quick Actions Section
                      Row(
                        children: [
                          Icon(
                            Icons.flash_on_rounded,
                            color: isDark ? Colors.white : BlueTheme.primaryBlue,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Quick Actions",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : BlueTheme.darkBlue,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      // Quick Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: _buildQuickActionButton(
                              isDark,
                              title: "Add Employee",
                              icon: Icons.person_add_outlined,
                              color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                              onTap: () {
                                // Navigate to add employee screen
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildQuickActionButton(
                              isDark,
                              title: "View Reports",
                              icon: Icons.bar_chart_outlined,
                              color: isDark ? Colors.purple.shade400 : BlueTheme.secondaryBlue,
                              onTap: () {
                                // Navigate to reports screen
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _buildQuickActionButton(
                              isDark,
                              title: "Settings",
                              icon: Icons.settings_outlined,
                              color: isDark ? Colors.purple.shade500 : BlueTheme.darkBlue,
                              onTap: () {
                                // Navigate to settings
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildQuickActionButton(
                              isDark,
                              title: "Export Data",
                              icon: Icons.download_outlined,
                              color: Colors.purple,
                              onTap: () {
                                // Export data
                              },
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  String _getCurrentDate() {
    final now = DateTime.now();
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${weekdays[now.weekday - 1]}, ${now.day} ${months[now.month - 1]} ${now.year}';
  }

  Widget _buildEnhancedStatCard(
      bool isDark, {
        required String title,
        required String value,
        required IconData icon,
        required List<Color> gradientColors,
        required String percentage,
      }) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF16213E) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative gradient bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 5,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradientColors,
                ),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: gradientColors[0].withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        icon,
                        color: gradientColors[0],
                        size: 20,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: gradientColors[0].withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        percentage,
                        style: TextStyle(
                          fontSize: 10,
                          color: gradientColors[0],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: gradientColors[0],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityTile(
      bool isDark, {
        required IconData icon,
        required String title,
        required String time,
        required Color color,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF16213E) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.white : BlueTheme.darkBlue,
                  ),
                ),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 11,
                    color: isDark ? Colors.grey.shade500 : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.more_horiz,
            color: isDark ? Colors.grey.shade600 : Colors.grey.shade400,
            size: 16,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(
      bool isDark, {
        required String title,
        required IconData icon,
        required Color color,
        required VoidCallback onTap,
      }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15),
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
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}