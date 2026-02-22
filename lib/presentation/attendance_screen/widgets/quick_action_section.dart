import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/theme/app_theme.dart';
import 'elegant_action_button.dart';

class QuickActionsSection extends StatelessWidget {
  final bool isDark;
  final bool isCheckedIn;
  final DocumentReference employeeRef;

  const QuickActionsSection({
    super.key,
    required this.isDark,
    required this.isCheckedIn,
    required this.employeeRef,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF16213E) : Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue)
                .withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color:
                      (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue)
                          .withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.flash_on_rounded,
                  color: isDark
                      ? Colors.purple.shade300
                      : BlueTheme.primaryBlue,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : BlueTheme.darkBlue,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Check In Button
          ElegantActionButton(
            isDark: isDark,
            label: 'Check In',
            icon: Icons.login_outlined,
            isEnabled: !isCheckedIn,
            enabledColor: isDark
                ? Colors.purple.shade400
                : BlueTheme.primaryBlue,
            onPressed: () async {
              await employeeRef.collection("attendance").add({
                "checkIn": FieldValue.serverTimestamp(),
                "checkOut": null,
                "date": FieldValue.serverTimestamp(),
              });
              await employeeRef.update({
                "isCheckedIn": true,
                "lastCheckIn": FieldValue.serverTimestamp(),
              });
            },
          ),

          const SizedBox(height: 12),

          ElegantActionButton(
            isDark: isDark,
            label: 'Check Out',
            icon: Icons.logout_outlined,
            isEnabled: isCheckedIn,
            enabledColor: isDark
                ? Colors.purple.shade400
                : BlueTheme.primaryBlue,
            onPressed: () async {
              final query = await employeeRef
                  .collection("attendance")
                  .where("checkOut", isEqualTo: null)
                  .limit(1)
                  .get();

              if (query.docs.isNotEmpty) {
                await query.docs.first.reference.update({
                  "checkOut": FieldValue.serverTimestamp(),
                });
              }
              await employeeRef.update({
                "isCheckedIn": false,
                "lastCheckOut": FieldValue.serverTimestamp(),
              });
            },
          ),
        ],
      ),
    );
  }
}
