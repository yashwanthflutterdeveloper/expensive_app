import 'package:espensive_manager/app/modules/goalspage/controllers/goals_display_controller.dart';
import 'package:espensive_manager/app/modules/goalspage/widgets/budget_card.dart';
import 'package:espensive_manager/app/modules/goalspage/widgets/display_circular_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GoalsPage extends StatelessWidget {
  final GoalsDisplayController controller = Get.isRegistered<GoalsDisplayController>() ? Get.find() : Get.put(GoalsDisplayController());

  GoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Goals"),),
      body: Column(
        children: [
          const SizedBox(height: 20),
          SavingsProgressWidget(),
          SizedBox(height: 10,),
          budgetCard(),
          const SizedBox(height: 20),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.goals.isEmpty) {
                return const Center(child: Text("No goals added yet"));
              }

              return Container(
                decoration: BoxDecoration(
                  color: context.theme.cardColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Get.isDarkMode ? Colors.black.withOpacity(0.5) : Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: ListView.builder(
                  itemCount: controller.goals.length,
                  itemBuilder: (context, index) {
                    final goal = controller.goals[index];
                    return ListTile(
                      leading: const Icon(Icons.flag, color: Colors.blue),
                      title: Text(goal.title,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text("${goal.contributionType} • ${goal.date}"),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("₹${goal.amount.toStringAsFixed(2)}",
                            style: const TextStyle(
                                color: Colors.green, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
