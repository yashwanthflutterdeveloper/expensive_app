import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/expense_controller.dart';

class ExpenseListWidget extends StatelessWidget {
  final ExpenseController expenseController = Get.find();

  ExpenseListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final expenses = List.of(expenseController.expenses);
      if (expenses.isEmpty) return const Text("No Expense added yet");

      expenses.sort((a, b) => DateTime.parse(b.date).compareTo(DateTime.parse(a.date)));

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Expenses", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...expenses.map((expense) => Card(
            margin: const EdgeInsets.symmetric(vertical: 5),
            child: ListTile(
              leading: const Icon(Icons.remove, color: Colors.red, size: 30),
              title: Text(expense.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("${expense.category} • ${expense.date}"),
              trailing: Text("₹${expense.amount.toStringAsFixed(2)}",
                  style: const TextStyle(color: Colors.red)),
            ),
          )),
        ],
      );
    });
  }
}
