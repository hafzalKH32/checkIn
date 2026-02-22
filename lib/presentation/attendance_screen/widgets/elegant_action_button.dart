import 'package:flutter/material.dart';

class ElegantActionButton extends StatelessWidget {
  final bool isDark;
  final String label;
  final IconData icon;
  final bool isEnabled;
  final Color enabledColor;
  final VoidCallback onPressed;

  const ElegantActionButton({
    super.key,
    required this.isDark,
    required this.label,
    required this.icon,
    required this.isEnabled,
    required this.enabledColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final disabledColor = isDark ? Colors.grey.shade700 : Colors.grey.shade400;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        color: isEnabled ? enabledColor : disabledColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: isEnabled
            ? [
          BoxShadow(
            color: enabledColor.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isEnabled ? onPressed : null,
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: (isEnabled ? Colors.white : Colors.grey.shade600).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: isEnabled ? Colors.white : Colors.grey.shade500,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      color: isEnabled ? Colors.white : Colors.grey.shade500,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_rounded,
                  color: isEnabled ? Colors.white : Colors.grey.shade500,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}