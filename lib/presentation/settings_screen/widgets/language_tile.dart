import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

import 'language_dialogue.dart';

class LanguageTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final List<String> languages;
  final String selectedLanguage;
  final Function(String) onSelected;
  final bool isDarkMode;

  const LanguageTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.languages,
    required this.selectedLanguage,
    required this.onSelected,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF16213E) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (isDarkMode ? Colors.white : BlueTheme.primaryBlue)
                .withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => LanguageDialog(
              languages: languages,
              selectedLanguage: selectedLanguage,
              onSelected: onSelected,
              isDarkMode: isDarkMode,
            ),
          );
        },
        borderRadius: BorderRadius.circular(20),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: BlueTheme.primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: BlueTheme.primaryBlue, size: 22),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDarkMode ? Colors.white : BlueTheme.darkBlue,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDarkMode
                          ? Colors.grey.shade400
                          : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}
