import 'package:espensive_manager/app/modules/home/savings_page/controllers/add_income_saving_controller.dart';
import 'package:espensive_manager/app/modules/home/savings_page/controllers/expense_controller.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../models/remainderdisplay_models.dart';
import '../repository/reminderdisplay_repo.dart';
import '../../home/goals/controllers/addgoals_controller.dart';

class ReminderDashboardController extends GetxController {
  final ReminderDisplayRepository _repo = ReminderDisplayRepository();

  final IncomeController incomeController = Get.isRegistered<IncomeController>() ? Get.find<IncomeController>() : Get.put(IncomeController());
  final ExpenseController expenseController = Get.isRegistered<ExpenseController>() ? Get.find<ExpenseController>() : Get.put(ExpenseController());
  final GoalController goalController = Get.isRegistered<GoalController>() ? Get.find<GoalController>() : Get.put(GoalController());

  var reminders = <ReminderDisplayModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadReminders();

    // Update summary whenever income, expense, goals, or reminders change
    ever(reminders, (_) => calculateSummary());
    ever(incomeController.incomes, (_) => calculateSummary());
    ever(expenseController.expenses, (_) => calculateSummary());
    ever(goalController.goals, (_) => calculateSummary());
  }

  // CRUD Operations
  Future<void> loadReminders() async {
    isLoading.value = true;
    reminders.value = await _repo.fetchReminders();
    isLoading.value = false;
  }

  Future<void> addReminder(String title, double amount, String frequency, String date) async {
    final reminder = ReminderDisplayModel(
      id: const Uuid().v4(),
      title: title,
      amount: amount,
      frequency: frequency,
      date: date,
    );
    await _repo.addReminder(reminder);
    reminders.add(reminder);
  }

  Future<void> updateReminder(ReminderDisplayModel updatedReminder) async {
    await _repo.updateReminder(updatedReminder);
    int index = reminders.indexWhere((r) => r.id == updatedReminder.id);
    if (index != -1) reminders[index] = updatedReminder;
  }

  Future<void> deleteReminder(String id) async {
    await _repo.deleteReminder(id);
    reminders.removeWhere((r) => r.id == id);
  }

  String getDaysRemaining(String dateString) {
    try {
      final DateFormat formatter = DateFormat('dd-MM-yyyy');
      final DateTime reminderDate = formatter.parseStrict(dateString);
      final DateTime now = DateTime.now();
      final DateTime normalizedToday = DateTime(now.year, now.month, now.day);
      final DateTime normalizedReminderDate = DateTime(reminderDate.year, reminderDate.month, reminderDate.day);
      final int days = normalizedReminderDate.difference(normalizedToday).inDays;

      if (days < 0) return "Overdue!";
      if (days == 0) return "Due Today!";
      if (days == 1) return "1 day remaining";
      return "$days days remaining";
    } catch (e) {
      return "Date Invalid";
    }
  }

  // Summary Calculation
  var summary = <String, double>{}.obs;

  void calculateSummary() {
    final totalIncome = incomeController.incomes.fold<double>(0, (sum, item) => sum + item.amount);
    final totalExpense = expenseController.expenses.fold<double>(0, (sum, item) => sum + item.amount);
    final totalGoals = goalController.goals.fold<double>(0, (sum, g) => sum + g.amount);
    final totalReminders = reminders.fold<double>(0, (sum, r) => sum + r.amount);
    final totalOutflow = totalExpense + totalGoals + totalReminders;
    final remainingBalance = totalIncome - totalOutflow;

    summary.value = {
      "income": totalIncome,
      "expense": totalExpense,
      "goals": totalGoals,
      "reminders": totalReminders,
      "totalOutflow": totalOutflow,
      "remaining": remainingBalance,
    };
  }
}
