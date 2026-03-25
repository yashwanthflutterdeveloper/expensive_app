import 'package:espensive_manager/app/modules/goalspage/controllers/goals_display_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/dashboard/controllers/top_dashboard_controller.dart';

class SavingsProgressWidget extends StatelessWidget {
  final TopDashboardController dashboardController = Get.find();
  final GoalsDisplayController goalsController = Get.find();

  SavingsProgressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final totalGoal = goalsController.totalGoal;

      return Container(
        width: 210,
        height: 210,
        decoration: BoxDecoration(
          color: Color(0x7edcdfe3),
          borderRadius: BorderRadius.circular(300)
        ),
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.5,
          height: MediaQuery.of(context).size.width * 0.5,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              // boxShadow: [BoxShadow(blurRadius: 30,spreadRadius: 4, color: Colors.grey.withOpacity(0.5))],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: getSavingsPercent(),
                  strokeWidth: 150,
                  backgroundColor: Colors.grey.shade800,
                  color: Colors.blue,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "₹${totalGoal.toStringAsFixed(2)}",
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                ],
            ),
          ),
        ),
      );
    });
  }

  double getSavingsPercent() {
    final totalSaved = dashboardController.cards[2].amount.replaceAll("₹", "");
    final totalGoal = goalsController.totalGoal;
    return totalGoal == 0 ? 0 : (double.parse(totalSaved) / totalGoal).clamp(0, 1);
  }
}
