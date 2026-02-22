import 'package:Checkby/presentation/settings_screen/widgets/action_tile.dart';
import 'package:Checkby/presentation/settings_screen/widgets/animated_tile_wrapper.dart';
import 'package:Checkby/presentation/settings_screen/widgets/info_tile.dart';
import 'package:Checkby/presentation/settings_screen/widgets/language_tile.dart';
import 'package:Checkby/presentation/settings_screen/widgets/logout_button.dart';
import 'package:Checkby/presentation/settings_screen/widgets/section_header.dart';
import 'package:Checkby/presentation/settings_screen/widgets/settings_header.dart';
import 'package:Checkby/presentation/settings_screen/widgets/slider_tile.dart';
import 'package:Checkby/presentation/settings_screen/widgets/switch_tile.dart';
import 'package:Checkby/presentation/settings_screen/widgets/version_text.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_provider.dart';
import '../../utilis/settings_helper.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with SingleTickerProviderStateMixin {
  bool _notificationsEnabled = true;
  bool _biometricEnabled = false;
  String _selectedLanguage = 'English';
  double _fontSize = 1.0;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<String> _languages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Arabic',
  ];

  @override
  void initState() {
    super.initState();
    _loadSettings();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notificationsEnabled = prefs.getBool('notificationsEnabled') ?? true;
      _biometricEnabled = prefs.getBool('biometricEnabled') ?? false;
      _selectedLanguage = prefs.getString('selectedLanguage') ?? 'English';
      _fontSize = prefs.getDouble('fontSize') ?? 1.0;
    });
  }

  void _toggleDarkMode(bool value) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    themeProvider.toggleTheme();
  }

  Future<void> _logout() async {
    SettingsHelper.showLogoutDialog(context);
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: isDarkMode
          ? const Color(0xFF1A1A2E)
          : BlueTheme.backgroundBlue,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDarkMode
                ? [const Color(0xFF16213E), const Color(0xFF0F3460)]
                : [BlueTheme.backgroundBlue, Colors.white],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              children: [
                SettingsHeader(isDarkMode: isDarkMode),

                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(20),
                    children: [
                      SectionHeader(
                        title: "Appearance",
                        icon: Icons.palette_outlined,
                        isDarkMode: isDarkMode,
                      ),
                      const SizedBox(height: 15),

                      AnimatedTileWrapper(
                        index: 0,
                        child: SwitchTile(
                          icon: Icons.dark_mode_outlined,
                          title: "Dark Mode",
                          subtitle: "Switch between light and dark theme",
                          value: isDarkMode,
                          onChanged: _toggleDarkMode,
                          activeColor: Colors.purple,
                          isDarkMode: isDarkMode,
                        ),
                      ),

                      AnimatedTileWrapper(
                        index: 1,
                        child: SliderTile(
                          icon: Icons.format_size_outlined,
                          title: "Font Size",
                          subtitle: "Adjust text size",
                          value: _fontSize,
                          min: 0.8,
                          max: 1.4,
                          onChanged: (value) {
                            setState(() => _fontSize = value);
                            SettingsHelper.saveSetting('fontSize', value);
                          },
                          isDarkMode: isDarkMode,
                        ),
                      ),

                      const SizedBox(height: 25),

                      SectionHeader(
                        title: "Preferences",
                        icon: Icons.tune_outlined,
                        isDarkMode: isDarkMode,
                      ),
                      const SizedBox(height: 15),

                      AnimatedTileWrapper(
                        index: 2,
                        child: SwitchTile(
                          icon: Icons.notifications_outlined,
                          title: "Notifications",
                          subtitle: "Receive push notifications",
                          value: _notificationsEnabled,
                          onChanged: (value) {
                            setState(() => _notificationsEnabled = value);
                            SettingsHelper.saveSetting(
                              'notificationsEnabled',
                              value,
                            );
                          },
                          activeColor: Colors.blue,
                          isDarkMode: isDarkMode,
                        ),
                      ),

                      AnimatedTileWrapper(
                        index: 3,
                        child: SwitchTile(
                          icon: Icons.fingerprint_outlined,
                          title: "Biometric Login",
                          subtitle: "Use fingerprint or face ID",
                          value: _biometricEnabled,
                          onChanged: (value) {
                            setState(() => _biometricEnabled = value);
                            SettingsHelper.saveSetting(
                              'biometricEnabled',
                              value,
                            );
                          },
                          activeColor: Colors.green,
                          isDarkMode: isDarkMode,
                        ),
                      ),

                      AnimatedTileWrapper(
                        index: 4,
                        child: LanguageTile(
                          icon: Icons.language_outlined,
                          title: "Language",
                          subtitle: _selectedLanguage,
                          languages: _languages,
                          selectedLanguage: _selectedLanguage,
                          onSelected: (language) {
                            setState(() => _selectedLanguage = language);
                            SettingsHelper.saveSetting(
                              'selectedLanguage',
                              language,
                            );
                          },
                          isDarkMode: isDarkMode,
                        ),
                      ),

                      const SizedBox(height: 25),

                      SectionHeader(
                        title: "Account",
                        icon: Icons.account_circle_outlined,
                        isDarkMode: isDarkMode,
                      ),
                      const SizedBox(height: 15),

                      AnimatedTileWrapper(
                        index: 5,
                        child: InfoTile(
                          icon: Icons.email_outlined,
                          title: "Email",
                          subtitle:
                              FirebaseAuth.instance.currentUser?.email ??
                              "user@example.com",
                          isDarkMode: isDarkMode,
                        ),
                      ),

                      AnimatedTileWrapper(
                        index: 6,
                        child: InfoTile(
                          icon: Icons.badge_outlined,
                          title: "Member Since",
                          subtitle: "January 2024",
                          isDarkMode: isDarkMode,
                        ),
                      ),

                      const SizedBox(height: 25),

                      SectionHeader(
                        title: "Support",
                        icon: Icons.support_agent_outlined,
                        isDarkMode: isDarkMode,
                      ),
                      const SizedBox(height: 15),

                      AnimatedTileWrapper(
                        index: 7,
                        child: ActionTile(
                          icon: Icons.help_outline,
                          title: "Help Center",
                          subtitle: "Get help with using the app",
                          onTap: () {},
                          isDarkMode: isDarkMode,
                        ),
                      ),

                      AnimatedTileWrapper(
                        index: 8,
                        child: ActionTile(
                          icon: Icons.privacy_tip_outlined,
                          title: "Privacy Policy",
                          subtitle: "Read our privacy policy",
                          onTap: () {},
                          isDarkMode: isDarkMode,
                        ),
                      ),

                      AnimatedTileWrapper(
                        index: 9,
                        child: ActionTile(
                          icon: Icons.policy_outlined,
                          title: "Terms of Service",
                          subtitle: "Read our terms and conditions",
                          onTap: () {},
                          isDarkMode: isDarkMode,
                        ),
                      ),

                      const SizedBox(height: 30),

                      LogoutButton(onPressed: _logout, isDarkMode: isDarkMode),

                      const SizedBox(height: 20),

                      VersionText(isDarkMode: isDarkMode),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
