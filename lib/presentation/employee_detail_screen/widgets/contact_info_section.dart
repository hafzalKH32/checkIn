import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'contact_tile.dart';

class ContactInfoSection extends StatelessWidget {
  final bool isDark;

  const ContactInfoSection({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Email
        ContactTile(
          isDark: isDark,
          icon: Icons.email_outlined,
          label: "Email",
          value: "employee@company.com",
          color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
        ),

        // Phone
        ContactTile(
          isDark: isDark,
          icon: Icons.phone_outlined,
          label: "Phone",
          value: "+1 (555) 123-4567",
          color: isDark ? Colors.purple.shade400 : BlueTheme.secondaryBlue,
        ),
      ],
    );
  }
}