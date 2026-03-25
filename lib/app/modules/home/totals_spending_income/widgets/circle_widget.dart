import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/total_spending_exp_mian_controller.dart';

Widget buildCircleWidget(
    DashboardDetailController controller, {
      bool isIncome = false,
      bool isExpense = false,
      required double totalAmount,
    }) {
  return Obx(() {
    // Determine total dynamically
    double displayTotal = 0;

    if (isIncome) {
      displayTotal = controller.incomeData.fold(0.0, (sum, item) => sum + item.amount);
    } else if (isExpense) {
      displayTotal = controller.expenseData.fold(0.0, (sum, item) => sum + item.amount);
    } else {
      // Total = income + expenses
      displayTotal = controller.incomeData.fold(0.0, (sum, item) => sum + item.amount) -
          controller.expenseData.fold(0.0, (sum, item) => sum + item.amount);
    }

    return Center(
      child: Container(
        height: 200,
        width: 200,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [
              Color(0xFF2FDAFF),
              Color(0xFF0E33F3),
            ],
            begin: Alignment.topRight,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              spreadRadius: 5,
              color: Colors.grey.withOpacity(0.5),
            ),
          ],
        ),
        child: Center(
          child: Text(
            "\₹${displayTotal.toStringAsFixed(2)}",
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  });
}
