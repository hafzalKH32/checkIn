import 'package:Checkby/presentation/profile_screen/widgets/skip_chip.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class SkillsSection extends StatelessWidget {
  final bool isDark;

  const SkillsSection({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        SkillChip(
          label: "Flutter",
          color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
        ),
        SkillChip(
          label: "Firebase",
          color: isDark ? Colors.purple.shade400 : BlueTheme.secondaryBlue,
        ),
        const SkillChip(label: "UI/UX", color: Colors.purple),
        const SkillChip(label: "Dart", color: Colors.teal),
        const SkillChip(label: "Git", color: Colors.orange),
        const SkillChip(label: "REST API", color: Colors.pink),
      ],
    );
  }
}
