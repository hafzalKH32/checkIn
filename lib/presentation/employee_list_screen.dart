// lib/screens/employee_list_screen.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';

import '../core/theme/theme_provider.dart';
import 'employee_detail_screen.dart';

class EmployeeListScreen extends StatelessWidget {
  const EmployeeListScreen({super.key});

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
          child: Column(
            children: [
              // Custom Header
              Container(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Team Members",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : BlueTheme.darkBlue,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Manage your workforce",
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                    // Search and Filter Buttons
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF16213E) : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: (isDark ? Colors.white : BlueTheme.primaryBlue).withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.search,
                            color: isDark ? Colors.white : BlueTheme.primaryBlue,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF16213E) : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: (isDark ? Colors.white : BlueTheme.primaryBlue).withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.filter_list,
                            color: isDark ? Colors.white : BlueTheme.primaryBlue,
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Employee List with Stats inside StreamBuilder
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection("employees")
                      .orderBy("name")
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error_outline, size: 50, color: Colors.red[300]),
                            const SizedBox(height: 10),
                            Text("Something went wrong",
                                style: TextStyle(color: Colors.red[300])),
                          ],
                        ),
                      );
                    }

                    if (!snapshot.hasData) {
                      return Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                              isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue
                          ),
                        ),
                      );
                    }

                    final employees = snapshot.data!.docs;

                    return Column(
                      children: [
                        // Stats Summary Row
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              _buildSummaryChip(
                                isDark,
                                "Total",
                                employees.length.toString(),
                                isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                              ),
                              const SizedBox(width: 10),
                              _buildSummaryChip(
                                isDark,
                                "Active",
                                _getActiveCount(employees),
                                Colors.green,
                              ),
                              const SizedBox(width: 10),
                              _buildSummaryChip(
                                isDark,
                                "Inactive",
                                _getInactiveCount(employees),
                                Colors.orange,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Employee List
                        Expanded(
                          child: employees.isEmpty
                              ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                    Icons.people_outline,
                                    size: 60,
                                    color: isDark ? Colors.grey.shade600 : Colors.grey.shade400
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "No employees found",
                                  style: TextStyle(
                                      color: isDark ? Colors.grey.shade500 : Colors.grey.shade600
                                  ),
                                ),
                              ],
                            ),
                          )
                              : ListView.builder(
                            padding: const EdgeInsets.all(20),
                            itemCount: employees.length,
                            itemBuilder: (context, index) {
                              final data = employees[index].data() as Map<String, dynamic>;
                              final name = data["name"] ?? "No Name";
                              final role = data["role"] ?? "No Role";
                              final email = data["email"] ?? "";
                              final isCheckedIn = data["isCheckedIn"] ?? false;
                              final id = employees[index].id;

                              return _buildEmployeeCard(
                                context,
                                isDark: isDark,
                                name: name,
                                role: role,
                                email: email,
                                isCheckedIn: isCheckedIn,
                                id: id,
                                index: index,
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getActiveCount(List<QueryDocumentSnapshot> employees) {
    int count = 0;
    for (var doc in employees) {
      final data = doc.data() as Map<String, dynamic>;
      if (data["isCheckedIn"] == true) count++;
    }
    return count.toString();
  }

  String _getInactiveCount(List<QueryDocumentSnapshot> employees) {
    int count = 0;
    for (var doc in employees) {
      final data = doc.data() as Map<String, dynamic>;
      if (data["isCheckedIn"] != true) count++;
    }
    return count.toString();
  }

  Widget _buildSummaryChip(bool isDark, String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            "$label: $value",
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmployeeCard(
      BuildContext context, {
        required bool isDark,
        required String name,
        required String role,
        required String email,
        required bool isCheckedIn,
        required String id,
        required int index,
      }) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: 300 + (index * 50)),
      curve: Curves.easeOutQuad,
      builder: (context, double value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF16213E) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue).withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EmployeeDetailScreen(
                    id: id,
                    name: name,
                    role: role,
                  ),
                ),
              );
            },
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Profile Image with Status Indicator
                  Stack(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: isDark
                                ? [Colors.purple.shade400.withOpacity(0.7), Colors.purple.shade600]
                                : [BlueTheme.primaryBlue.withOpacity(0.7), BlueTheme.secondaryBlue],
                          ),
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: (isDark ? Colors.purple.shade400 : BlueTheme.primaryBlue).withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 2,
                        right: 2,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isCheckedIn ? Colors.green : Colors.orange,
                            border: Border.all(
                              color: Colors.white,
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: isCheckedIn ? Colors.green : Colors.orange,
                                blurRadius: 4,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(width: 16),

                  // Employee Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                name,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : BlueTheme.darkBlue,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            role,
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.email_outlined,
                              size: 12,
                              color: isDark ? Colors.grey.shade500 : Colors.grey.shade600,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                email.isEmpty ? "No email" : email,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: isDark ? Colors.grey.shade500 : Colors.grey.shade600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Arrow and Status
                  Column(
                    children: [
                      Text(
                        isCheckedIn ? "Active" : "Inactive",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: isCheckedIn ? Colors.green : Colors.orange,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}