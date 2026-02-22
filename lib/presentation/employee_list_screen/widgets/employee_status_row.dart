import 'package:Checkby/presentation/employee_list_screen/widgets/summary_chip.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/theme/app_theme.dart';
import '../../../utilis/employee_status_helper.dart';


class EmployeeStatsRow extends StatelessWidget {
  final bool isDark;
  final List<QueryDocumentSnapshot> employees;

  const EmployeeStatsRow({
    super.key,
    required this.isDark,
    required this.employees,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          SummaryChip(
            isDark: isDark,
            label: "Total",
            value: employees.length.toString(),
            color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
          ),
          const SizedBox(width: 10),
          SummaryChip(
            isDark: isDark,
            label: "Active",
            value: EmployeeStatsHelper.getActiveCount(employees),
            color: Colors.green,
          ),
          const SizedBox(width: 10),
          SummaryChip(
            isDark: isDark,
            label: "Inactive",
            value: EmployeeStatsHelper.getInactiveCount(employees),
            color: Colors.orange,
          ),
        ],
      ),
    );
  }
}