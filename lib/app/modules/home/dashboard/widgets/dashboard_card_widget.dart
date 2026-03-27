import 'package:espensive_manager/app/modules/home/dashboard/models/middle_dashboard_model.dart';
import 'package:espensive_manager/app/modules/home/dashboard/models/top_dashboard_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardCardWidget extends StatelessWidget {
  final DashboardCard card;
  final bool isSelected;
  final VoidCallback onTap;

  const DashboardCardWidget({
    super.key,
    required this.card,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // 🎨 Dynamic Premium Gradients based on card title
    LinearGradient getCardGradient() {
      final title = card.title.toLowerCase();
      if (title.contains('income')) {
        return const LinearGradient(
          colors: [Color(0xFF00B4DB), Color(0xFF0083B0)],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        );
      } else if (title.contains('expense')) {
        return const LinearGradient(
          colors: [Color(0xFFFF416C), Color(0xFFFF4B2B)],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        );
      } else {
        return const LinearGradient(
          colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        );
      }
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        width: isSelected ? 190 : 170, // Slight popup effect 
        margin: EdgeInsets.only(right: 16, bottom: isSelected ? 8 : 4, top: isSelected ? 0 : 4),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28), // Softer corners
          gradient: isSelected ? getCardGradient() : null,
          color: isSelected ? null : context.theme.cardColor,
          boxShadow: isSelected ? [
            BoxShadow(
              color: getCardGradient().colors.last.withOpacity(0.4),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 8),
            ),
          ] : [
            BoxShadow(
              color: Get.isDarkMode ? Colors.black38 : Colors.grey.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
          border: isSelected 
              ? null 
              : Border.all(color: Get.isDarkMode ? Colors.white12 : Colors.grey.withOpacity(0.2), width: 1.5),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // 💧 Decorative Watermark Icon
            Positioned(
              right: -15,
              bottom: -15,
              child: Icon(
                card.icon,
                size: 90,
                color: isSelected 
                    ? Colors.white.withOpacity(0.15) 
                    : (Get.isDarkMode ? Colors.white.withOpacity(0.03) : Colors.black.withOpacity(0.03)),
              ),
            ),
            
            // Text Content
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white.withOpacity(0.2) : (Get.isDarkMode ? Colors.white12 : Colors.grey.withOpacity(0.1)),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(card.icon, size: 22, color: isSelected ? Colors.white : (Get.isDarkMode ? Colors.white70 : Colors.black87)),
                ),
                const SizedBox(height: 16),
                Text(
                  card.title.toUpperCase(),
                  style: TextStyle(
                    color: isSelected ? Colors.white.withOpacity(0.9) : (Get.isDarkMode ? Colors.white60 : Colors.black54),
                    fontSize: 12,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    card.amount,
                    style: TextStyle(
                      color: isSelected ? Colors.white : (Get.isDarkMode ? Colors.white : Colors.black87),
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
