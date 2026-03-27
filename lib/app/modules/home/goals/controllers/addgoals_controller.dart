import 'package:espensive_manager/app/modules/home/goals/models/addgoals_models.dart';
import 'package:espensive_manager/app/modules/home/goals/repository/addgoals_repository.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

import '../../notification/controllers/notification_controller.dart';
import '../../notification/models/notification_model.dart';

class GoalController extends GetxController {
  final GoalRepository _repo = GoalRepository();

  var goals = <GoalModel>[].obs;
  var isLoading = false.obs;
  @override
  void onInit() {
    super.onInit();
    loadGoals(); // Load incomes when controllers is initialized
  }
  Future<void> addGoal(String title, double amount, String contributionType, String date) async {
    try {
      isLoading.value = true;
      final goal = GoalModel(
        id: const Uuid().v4(),
        title: title,
        amount: amount,
        contributionType: contributionType,
        date: date,
      );
      Get.find<NotificationController>().addNotification(
        NotificationModel(
          id: const Uuid().v4(),
          process: "Goals",
          title: title,
          category: "goals",
          amount: amount,
          dateTime: DateTime.now(),
          isIncome: true,
        ),
      );
      goals.add(goal);
      goals.refresh(); // ✅ Triggers Obx rebuild immediately

      await _repo.addGoal(goal);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadGoals() async {
    isLoading.value = true;
    goals.value = await _repo.fetchGoals();
    isLoading.value = false;
  }
}
