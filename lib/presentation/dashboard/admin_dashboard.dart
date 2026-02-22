import 'package:Checkby/presentation/dashboard/widgets/activity_list.dart';
import 'package:Checkby/presentation/dashboard/widgets/header_widget.dart';
import 'package:Checkby/presentation/dashboard/widgets/quick_action_grid.dart';
import 'package:Checkby/presentation/dashboard/widgets/quick_action_tile.dart';
import 'package:Checkby/presentation/dashboard/widgets/recent_activity_tile.dart';
import 'package:Checkby/presentation/dashboard/widgets/stat_grid.dart';
import 'package:Checkby/presentation/dashboard/widgets/statitics_tile.dart';
import 'package:Checkby/presentation/dashboard/widgets/welcome_card.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_provider.dart';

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
            stream: FirebaseFirestore.instance
                .collection("employees")
                .snapshots(),
            builder: (context, snapshot) {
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
                      HeaderWidget(isDark: isDark),

                      const SizedBox(height: 25),

                      WelcomeCard(isDark: isDark),

                      const SizedBox(height: 25),

                      StatisticsTitle(isDark: isDark),

                      const SizedBox(height: 15),

                      StatsGrid(
                        isDark: isDark,
                        total: total,
                        active: active,
                        inactive: inactive,
                        late: late,
                      ),

                      const SizedBox(height: 25),

                      RecentActivityTitle(isDark: isDark),

                      const SizedBox(height: 15),

                      ActivityList(isDark: isDark),

                      const SizedBox(height: 25),

                      QuickActionsTitle(isDark: isDark),

                      const SizedBox(height: 15),

                      QuickActionsGrid(isDark: isDark),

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
}
