import 'package:Checkby/presentation/profile_screen/widgets/activity_list.dart';
import 'package:Checkby/presentation/profile_screen/widgets/info_tile.dart';
import 'package:Checkby/presentation/profile_screen/widgets/logout_button.dart';
import 'package:Checkby/presentation/profile_screen/widgets/profile_header.dart';
import 'package:Checkby/presentation/profile_screen/widgets/profile_loader.dart';
import 'package:Checkby/presentation/profile_screen/widgets/section_header.dart';
import 'package:Checkby/presentation/profile_screen/widgets/skill_section.dart';
import 'package:Checkby/presentation/profile_screen/widgets/stats_row.dart';
import 'package:Checkby/presentation/profile_screen/widgets/version_text.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final user = FirebaseAuth.instance.currentUser!;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection("employees")
            .doc(user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return ProfileLoader(isDark: isDark);
          }

          final data = snapshot.data!.data() as Map<String, dynamic>;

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
                    children: [
                      ProfileHeader(
                        isDark: isDark,
                        name: data["name"] ?? "User Name",
                        role: data["role"] ?? "Employee",
                        userId: user.uid,
                      ),

                      const SizedBox(height: 25),

                      StatsRow(isDark: isDark),

                      const SizedBox(height: 25),

                      SectionHeader(
                        isDark: isDark,
                        title: "Contact Information",
                        icon: Icons.contact_mail_outlined,
                      ),
                      const SizedBox(height: 15),

                      InfoTile(
                        isDark: isDark,
                        icon: Icons.email_outlined,
                        label: "Email",
                        value: data["email"] ?? user.email ?? "Not provided",
                        color: isDark
                            ? Colors.purple.shade300
                            : BlueTheme.primaryBlue,
                      ),

                      InfoTile(
                        isDark: isDark,
                        icon: Icons.phone_outlined,
                        label: "Phone",
                        value: data["phone"] ?? "+1 (555) 123-4567",
                        color: isDark
                            ? Colors.purple.shade400
                            : BlueTheme.secondaryBlue,
                      ),

                      InfoTile(
                        isDark: isDark,
                        icon: Icons.location_on_outlined,
                        label: "Location",
                        value: data["location"] ?? "San Francisco, CA",
                        color: isDark
                            ? Colors.purple.shade500
                            : BlueTheme.darkBlue,
                      ),

                      const SizedBox(height: 25),

                      SectionHeader(
                        isDark: isDark,
                        title: "Skills & Expertise",
                        icon: Icons.psychology_outlined,
                      ),
                      const SizedBox(height: 15),

                      SkillsSection(isDark: isDark),

                      const SizedBox(height: 25),

                      SectionHeader(
                        isDark: isDark,
                        title: "Recent Activity",
                        icon: Icons.history_outlined,
                      ),
                      const SizedBox(height: 15),

                      ActivityList(isDark: isDark),

                      const SizedBox(height: 30),

                      LogoutButton(isDark: isDark),

                      const SizedBox(height: 20),

                      VersionText(isDark: isDark),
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
}
