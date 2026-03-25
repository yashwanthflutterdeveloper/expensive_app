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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        margin: const EdgeInsets.only(right: 16,bottom: 6),

        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: isSelected
              ? const LinearGradient(
            colors: [Color(0xFF4A90E2), Color(0xFF007AFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
              : null,
          color: isSelected ? null : Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(card.icon, color: isSelected ? Colors.white : Colors.black54),
            const SizedBox(height: 16),
            Text(
              card.title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black54,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              card.amount,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
