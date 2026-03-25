import 'package:espensive_manager/app/modules/home/goals/controllers/addgoals_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GoalListWidget extends StatelessWidget {
  final GoalController controller = Get.find();

  GoalListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.goals.isEmpty) return const Text("No goals added yet");

      return ListView.builder(
        shrinkWrap: true,
        itemCount: controller.goals.length,
        itemBuilder: (context, index) {
          final goal = controller.goals[index];
          return ListTile(
            title: Text(goal.title),
            subtitle: Text("${goal.contributionType} • ${goal.date}"),
            trailing: Text("₹${goal.amount.toStringAsFixed(2)}"),
          );
        },
      );
    });
  }
}
