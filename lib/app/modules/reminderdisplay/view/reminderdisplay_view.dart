import 'package:espensive_manager/app/modules/reminderdisplay/controllers/reminderdiplay_controller.dart';
import 'package:espensive_manager/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/summary_card_widget.dart';
import '../widgets/pie_chart_widget.dart';
import '../widgets/edit_reminder_page.dart';
import '../../Reminders/views/reminderpage.dart';

class ReminderDashboardPage extends StatelessWidget {
  final ReminderDashboardController controller = Get.put(ReminderDashboardController());

  ReminderDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Reminders & Overview"),
        actions: [IconButton(
          icon: const Icon(Icons.add),
          onPressed: () => Get.toNamed(AppRoutes.reminder),
        ),

        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
        final summary = controller.summary;

        // Prepare pie chart data
        final pieData = {
          "Income": summary["income"] ?? 0,
          "Expenses": summary["expense"] ?? 0,
          "Goals": summary["goals"] ?? 0,
          "Reminders": summary["reminders"] ?? 0,
        };
        final pieColors = {
          "Income": Colors.green,
          "Expenses": Colors.red,
          "Goals": Colors.orange,
          "Reminders": Colors.purple,
        };

        return SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              // 🔹 Summary Cards
              Card(
                margin: const EdgeInsets.all(8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text("Financial Overview", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(height: 12),
                      SummaryCardWidget(label: "Total Income", amount: summary["income"] ?? 0, color: Colors.green),
                      SummaryCardWidget(label: "Total Expenses", amount: summary["expense"] ?? 0, color: Colors.red),
                      SummaryCardWidget(label: "Total Goals", amount: summary["goals"] ?? 0, color: Colors.orange),
                      SummaryCardWidget(label: "Total Reminders", amount: summary["reminders"] ?? 0, color: Colors.purple),
                      const Divider(thickness: 1),
                      SummaryCardWidget(label: "Total Outflow", amount: summary["totalOutflow"] ?? 0, color: Colors.blueGrey),
                      SummaryCardWidget(
                        label: "Remaining Balance",
                        amount: summary["remaining"] ?? 0,
                        color: (summary["remaining"] ?? 0) < 0 ? Colors.red : Colors.green,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 🔹 Pie Chart Widget
              Card(
                margin: const EdgeInsets.all(8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text("Financial Distribution", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(height: 12),
                      PieChartWidget(data: pieData, colors: pieColors),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 🔹 Reminder List
              controller.reminders.isEmpty
                  ? const Center(child: Text("No reminders yet."))
                  : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.reminders.length,
                itemBuilder: (context, index) {
                  final reminder = controller.reminders[index];
                  final daysStatus = controller.getDaysRemaining(reminder.date);

                  Color statusColor = Colors.green;
                  if (daysStatus.contains("Overdue")) statusColor = Colors.red;
                  if (daysStatus.contains("Today")) statusColor = Colors.orange;

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      leading: const Icon(Icons.notifications),
                      title: Text(reminder.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("${reminder.frequency} - due on ${reminder.date}"),
                          Text(daysStatus, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => Get.to(() => EditReminderPage(reminder: reminder)),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => controller.deleteReminder(reminder.id),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      }),
    );
  }
}
