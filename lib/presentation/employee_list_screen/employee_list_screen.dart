import 'package:Checkby/presentation/employee_list_screen/widgets/employee_card.dart';
import 'package:Checkby/presentation/employee_list_screen/widgets/employee_empty.dart';
import 'package:Checkby/presentation/employee_list_screen/widgets/employee_header.dart';
import 'package:Checkby/presentation/employee_list_screen/widgets/employee_list_error.dart';
import 'package:Checkby/presentation/employee_list_screen/widgets/employee_list_loader.dart';
import 'package:Checkby/presentation/employee_list_screen/widgets/employee_status_row.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_provider.dart';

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
              EmployeeHeader(isDark: isDark),

              const SizedBox(height: 10),

              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection("employees")
                      .orderBy("name")
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return EmployeeListError(isDark: isDark);
                    }

                    if (!snapshot.hasData) {
                      return EmployeeListLoader(isDark: isDark);
                    }

                    final employees = snapshot.data!.docs;

                    return Column(
                      children: [
                        EmployeeStatsRow(isDark: isDark, employees: employees),

                        const SizedBox(height: 20),

                        Expanded(
                          child: employees.isEmpty
                              ? EmptyEmployee(isDark: isDark)
                              : ListView.builder(
                                  padding: const EdgeInsets.all(20),
                                  itemCount: employees.length,
                                  itemBuilder: (context, index) {
                                    final data =
                                        employees[index].data()
                                            as Map<String, dynamic>;
                                    final name = data["name"] ?? "No Name";
                                    final role = data["role"] ?? "No Role";
                                    final email = data["email"] ?? "";
                                    final isCheckedIn =
                                        data["isCheckedIn"] ?? false;
                                    final id = employees[index].id;

                                    return EmployeeCard(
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
}
