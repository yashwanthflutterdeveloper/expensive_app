import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../controllers/goals_display_controller.dart';
import '../../home/dashboard/controllers/top_dashboard_controller.dart';

final GoalsDisplayController goalsController = Get.find();
final TopDashboardController topDashboardController = Get.find();

Widget budgetCard() {
  return Obx(() {
    // ✅ 1. Calculate total goals
    double totalGoals = 0;
    for (var goal in goalsController.goals) {
      totalGoals += goal.amount ?? 0.0;
    }

    // ✅ 2. Get total savings safely (from dashboard controller)
    // Get total savings from TopDashboardController
    double totalSavings = 0.0;
    if (topDashboardController.cards.isNotEmpty) {
      final amountString = topDashboardController.cards.last.amount.replaceAll(RegExp(r'[^0-9.-]'), '');
      totalSavings = double.tryParse(amountString) ?? 0.0;
    }

    // ✅ 3. Calculate progress (0.0 to 1.0)
    double progress =
    totalSavings > 0 ? (totalGoals / totalSavings).clamp(0.0, 1.0) : 0.0;

    // ✅ 4. Format current month as "Oct 2025"
    String currentMonth = DateFormat('MMM yyyy').format(DateTime.now());

    // ✅ 5. UI Layout
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Get.isDarkMode ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Get.isDarkMode ? Colors.black54 : Colors.grey.withOpacity(0.3),
            blurRadius: 15,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🗓 Month Header
          Row(
            children: [
              Icon(Icons.calendar_month_rounded, color: Get.isDarkMode ? Colors.white70 : Colors.black54),
              const SizedBox(width: 10),
              Text(
                currentMonth,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
          const Text("Total Goals for this Month",
              style: TextStyle(fontSize: 16)),

          // 💰 Total Goals
          Text(
            "₹${totalGoals.toStringAsFixed(2)}",
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),

          const SizedBox(height: 8),

          // 💸 Total Savings
          Text(
            "Total Savings: ₹${totalSavings.toStringAsFixed(2)}",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),

          const SizedBox(height: 16),

          // 📊 Progress Bar (Working!)
          LinearPercentIndicator(
            lineHeight: 50.0,
            percent: progress.isNaN ? 0.0 : progress,
            progressColor: progress >= 1.0 ? (Get.isDarkMode ? Colors.white : Colors.black) : Colors.blue,
            animation: true,
            barRadius: const Radius.circular(10),
            center: Text(
              "${(progress * 100).toStringAsFixed(1)}%",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 10,
              ),
            ),
          ),

          const SizedBox(height: 6),
          Text(
            "Progress: ${(progress * 100).toStringAsFixed(1)}%",
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.bold, color: Get.isDarkMode ? Colors.white70 : Colors.black54),
          ),
        ],
      ),
    );
  });
}
