import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class LanguageDialog extends StatelessWidget {
  final List<String> languages;
  final String selectedLanguage;
  final Function(String) onSelected;
  final bool isDarkMode;

  const LanguageDialog({
    super.key,
    required this.languages,
    required this.selectedLanguage,
    required this.onSelected,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(
        'Select Language',
        style: TextStyle(color: isDarkMode ? Colors.white : BlueTheme.darkBlue),
      ),
      backgroundColor: isDarkMode ? const Color(0xFF16213E) : Colors.white,
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: languages.length,
          itemBuilder: (context, index) {
            final language = languages[index];
            return ListTile(
              title: Text(
                language,
                style: TextStyle(
                  color: isDarkMode ? Colors.white : BlueTheme.darkBlue,
                ),
              ),
              trailing: language == selectedLanguage
                  ? Icon(Icons.check, color: BlueTheme.primaryBlue)
                  : null,
              onTap: () {
                Navigator.pop(context);
                onSelected(language);
              },
            );
          },
        ),
      ),
    );
  }
}
