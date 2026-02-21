// lib/screens/home_screen.dart (Alternative version)
import 'package:Checkby/presentation/attendance_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_provider.dart';
import 'admin_dashboard.dart';
import 'employee_list_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    AdminDashboard(),
    EmployeeListScreen(),
    AttendanceScreen(),
    ProfileScreen(),
    SettingsScreen(),
  ];

  final List<String> _titles = [
    "Dashboard",
    "Employees",
    "Attendance",
    "Profile",
    "Settings",
  ];

  final List<IconData> _icons = [
    Icons.dashboard_outlined,
    Icons.people_outline,
    Icons.access_time_outlined,
    Icons.person_outline,
    Icons.settings_outlined,
  ];

  final List<IconData> _activeIcons = [
    Icons.dashboard,
    Icons.people,
    Icons.access_time,
    Icons.person,
    Icons.settings,
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final primaryColor = isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue;

    return Scaffold(
      extendBody: true, // This allows content to go behind the bottom bar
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
        child: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
      ),

      // Beautiful Bottom Navigation Bar
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: primaryColor.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 5),
              spreadRadius: 0,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            type: BottomNavigationBarType.fixed,
            backgroundColor: isDark ? const Color(0xFF1E1E2E) : Colors.white,
            selectedItemColor: primaryColor,
            unselectedItemColor: isDark ? Colors.grey.shade500 : Colors.grey.shade400,
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 11,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 10,
            ),
            elevation: 0,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            items: List.generate(5, (index) {
              final isSelected = _currentIndex == index;
              return BottomNavigationBarItem(
                icon: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.all(isSelected ? 12 : 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? primaryColor.withOpacity(0.15)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                    _icons[index],
                    size: isSelected ? 24 : 22,
                    color: isSelected
                        ? primaryColor
                        : (isDark ? Colors.grey.shade500 : Colors.grey.shade400),
                  ),
                ),
                activeIcon: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                      _activeIcons[index],
                      size: 24,
                      color: primaryColor
                  ),
                ),
                label: _titles[index],
              );
            }),
          ),
        ),
      ),
    );
  }
}