import 'package:get/get.dart';
import '../models/goals_display_model.dart';
import '../repository/goal_repo.dart';

class GoalsDisplayController extends GetxController {
  final GoalsDisplayReporitory _repo = GoalsDisplayReporitory();

  var goals = <GoalsDisplayModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadGoals();
  }

  /// Load all goals from repo
  Future<void> loadGoals() async {
    try {
      isLoading.value = true;
      goals.value = await _repo.fetchGoals();
    } finally {
      isLoading.value = false;
    }
  }

  /// Add a new goal
  Future<void> addGoal(GoalsDisplayModel goal) async {
    await _repo.addGoal(goal);
    goals.add(goal);
  }

  /// Update an existing goal
  Future<void> updateGoal(GoalsDisplayModel goal) async {
    await _repo.updateGoal(goal);
    int index = goals.indexWhere((g) => g.id == goal.id);
    if (index != -1) goals[index] = goal;
  }

  /// Delete a goal
  Future<void> deleteGoal(String id) async {
    goals.removeWhere((g) => g.id == id);
  }

  /// Total saved amount across all goals
  double get totalSaved => goals.fold(0, (sum, g) => sum + g.savedAmount);

  /// Total required amount across all goals
  double get totalGoal => goals.fold(0, (sum, g) => sum + g.amount);

  /// Percentage of total savings
  double get progressPercent =>
      totalGoal == 0 ? 0 : (totalSaved / totalGoal).clamp(0, 1);

  /// Get goals added today / last 24 hours
  List<GoalsDisplayModel> get todayGoals {
    final now = DateTime.now();
    return goals.where((g) {
      final goalDate = DateTime.parse(g.date);
      return goalDate.year == now.year &&
          goalDate.month == now.month &&
          goalDate.day == now.day;
    }).toList();
  }

  /// Get percentage progress for today goals
  double get todayProgressPercent {
    final today = todayGoals;
    final totalSavedToday = today.fold(0.0, (sum, g) => sum + g.savedAmount);
    final totalGoalToday = today.fold(0.0, (sum, g) => sum + g.amount);
    return totalGoalToday == 0 ? 0 : (totalSavedToday / totalGoalToday).clamp(0, 1);
  }
}
