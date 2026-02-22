import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../utilis/date_utilis.dart';

class HeaderWidget extends StatelessWidget {
  final bool isDark;

  const HeaderWidget({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Dashboard",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : BlueTheme.darkBlue,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              DateUtilsHelper.getCurrentDate(),
              style: TextStyle(
                fontSize: 14,
                color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF16213E) : Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: (isDark ? Colors.white : BlueTheme.primaryBlue)
                    .withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Icon(
            Icons.notifications_outlined,
            color: isDark ? Colors.white : BlueTheme.primaryBlue,
            size: 24,
          ),
        ),
      ],
    );
  }
}
