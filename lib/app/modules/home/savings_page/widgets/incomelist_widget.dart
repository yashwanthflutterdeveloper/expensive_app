import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/add_income_saving_controller.dart';
import 'package:intl/intl.dart';

class IncomeListWidget extends StatelessWidget {
  final IncomeController incomeController = Get.find();

  IncomeListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final incomes = List.of(incomeController.incomes);
      if (incomes.isEmpty) return const Text("No Income added yet");

      incomes.sort((a, b) => b.date.compareTo(a.date));

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Incomes", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...incomes.map((income) {
            DateTime dateTime = income.date as DateTime;
            String formattedDate = DateFormat('dd-MM-yyyy').format(dateTime);
            String formattedTime = DateFormat('h:mm a').format(dateTime);

            return Card(
              margin: const EdgeInsets.symmetric(vertical: 5),
              child: ListTile(
                leading: const Icon(Icons.add, color: Colors.green, size: 30),
                title: Text(income.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(formattedDate),
                    Text(formattedTime),
                  ],
                ),
                trailing: Text(
                  "₹${income.amount.toStringAsFixed(2)}",
                  style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                ),
              ),
            );
          }),
        ],
      );
    });
  }
}
