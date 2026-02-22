import 'package:Checkby/presentation/employee_detail_screen/widgets/attendance_stream_builder.dart';
import 'package:Checkby/presentation/employee_detail_screen/widgets/contact_info_section.dart';
import 'package:Checkby/presentation/employee_detail_screen/widgets/custom_sliver_app_bar.dart';
import 'package:Checkby/presentation/employee_detail_screen/widgets/quick_status_row.dart';
import 'package:Checkby/presentation/employee_detail_screen/widgets/section_tile.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_provider.dart';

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
            CustomSliverAppBar(isDark: isDark, name: name, role: role),

            // Content
            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  QuickStatsRow(isDark: isDark),

                  const SizedBox(height: 25),

                  SectionTitle(
                    isDark: isDark,
                    icon: Icons.today_outlined,
                    title: "Today's Attendance",
                  ),

                  const SizedBox(height: 15),

                  AttendanceStreamBuilder(
                    isDark: isDark,
                    attendanceRef: attendanceRef,
                  ),

                  const SizedBox(height: 25),

                  SectionTitle(
                    isDark: isDark,
                    icon: Icons.contact_mail_outlined,
                    title: "Contact Information",
                  ),

                  const SizedBox(height: 15),

                  ContactInfoSection(isDark: isDark),

                  const SizedBox(height: 20),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
