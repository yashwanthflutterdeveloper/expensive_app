import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/middle_dashboard_model.dart';

class MiddleDashboardCardWidget extends StatelessWidget {
  final MiddleDashboardCard card;
  final bool isSelected;
  final VoidCallback onTap;

  const MiddleDashboardCardWidget({
    super.key,
    required this.card,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 140,
        height: 55,
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected 
              ? (Get.isDarkMode ? Colors.blueAccent.withOpacity(0.2) : Colors.black) 
              : context.theme.cardColor,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected 
                ? (Get.isDarkMode ? Colors.blueAccent : Colors.black) 
                : (Get.isDarkMode ? Colors.white12 : Colors.grey.shade200),
            width: isSelected ? 1.5 : 1.0,
          ),
          boxShadow: isSelected && !Get.isDarkMode ? [
            BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 4))
          ] : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              card.icon,
              size: 22, // slightly smaller, cleaner look
              color: isSelected 
                  ? (Get.isDarkMode ? Colors.blueAccent : Colors.white)
                  : (Get.isDarkMode ? Colors.white54 : Colors.black54),
            ),
            const SizedBox(width: 8),
            Text(
              card.name,
              style: TextStyle(
                fontSize: 15,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                letterSpacing: 0.3,
                color: isSelected 
                    ? (Get.isDarkMode ? Colors.blueAccent : Colors.white) 
                    : (Get.isDarkMode ? Colors.white70 : Colors.black87),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
