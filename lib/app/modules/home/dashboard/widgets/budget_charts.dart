import 'package:espensive_manager/app/modules/reminderdisplay/controllers/reminderdiplay_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../reminderdisplay/widgets/pie_chart_widget.dart';
import '../../../reminderdisplay/widgets/summary_card_widget.dart';

class BudgetChartsPage extends StatelessWidget {
  final ReminderDashboardController controller =
  Get.put(ReminderDashboardController());

  BudgetChartsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Budget Overview"),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final summary = controller.summary;

        // Pie chart data
        final pieData = {
          "Income": summary["income"] ?? 0,
          "Expenses": summary["expense"] ?? 0,
          "Goals": summary["goals"] ?? 0,
          "Reminders": summary["reminders"] ?? 0,
        };
        final pieColors = {
          "Income": Colors.blue,
          "Expenses": Colors.red,
          "Goals": Colors.yellow.shade800,
          "Reminders": Colors.purple,
        };

        return SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              // 🔹 Financial Overview Cards
              Card(
                margin: const EdgeInsets.all(8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        "Financial Overview",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      const SizedBox(height: 12),
                      SummaryCardWidget(
                          label: "Total Income",
                          amount: summary["income"] ?? 0,
                          color: Colors.blue),
                      SummaryCardWidget(
                          label: "Total Expenses",
                          amount: summary["expense"] ?? 0,
                          color: Colors.red),
                      SummaryCardWidget(
                          label: "Total Goals",
                          amount: summary["goals"] ?? 0,
                          color: Colors.yellow.shade800),
                      SummaryCardWidget(
                          label: "Total Reminders",
                          amount: summary["reminders"] ?? 0,
                          color: Colors.purple),
                      const Divider(thickness: 1),
                      SummaryCardWidget(
                          label: "Total Outflow",
                          amount: summary["totalOutflow"] ?? 0,
                          color: Colors.blueGrey),
                      SummaryCardWidget(
                        label: "Remaining Balance",
                        amount: summary["remaining"] ?? 0,
                        color: (summary["remaining"] ?? 0) < 0
                            ? Colors.red
                            : Colors.green,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 🔹 Pie Chart
              Card(
                margin: const EdgeInsets.all(8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        "Financial Distribution",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      const SizedBox(height: 12),
                      PieChartWidget(data: pieData, colors: pieColors),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
