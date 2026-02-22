import 'package:Checkby/presentation/employee_list_screen/widgets/profile_image_status.dart';
import 'package:Checkby/presentation/employee_list_screen/widgets/status_arrow.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../employee_detail_screen/employee_detail_screen.dart';

import 'employee_details_column.dart';

class EmployeeCard extends StatelessWidget {
  final bool isDark;
  final String name;
  final String role;
  final String email;
  final bool isCheckedIn;
  final String id;
  final int index;

  const EmployeeCard({
    super.key,
    required this.isDark,
    required this.name,
    required this.role,
    required this.email,
    required this.isCheckedIn,
    required this.id,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: 300 + (index * 50)),
      curve: Curves.easeOutQuad,
      builder: (context, double value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF16213E) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue).withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EmployeeDetailScreen(
                    id: id,
                    name: name,
                    role: role,
                  ),
                ),
              );
            },
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  ProfileImageWithStatus(
                    isDark: isDark,
                    isCheckedIn: isCheckedIn,
                  ),

                  const SizedBox(width: 16),

                  EmployeeDetailsColumn(
                    isDark: isDark,
                    name: name,
                    role: role,
                    email: email,
                  ),

                  StatusAndArrow(
                    isDark: isDark,
                    isCheckedIn: isCheckedIn,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}