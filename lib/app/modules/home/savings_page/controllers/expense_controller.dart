import 'package:espensive_manager/app/modules/home/notification/controllers/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:another_flushbar/flushbar.dart';
import '../../notification/models/notification_model.dart';
import '../models/expense_model.dart';
import '../repository/expense_repo.dart';
class ExpenseController extends GetxController {
  final ExpenseRepository _repo = ExpenseRepository();

  var expenses = <TransactionModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadExpenses();
  }

  Future<void> addExpense(
      String title,
      double amount,
      String category,
      String date,
      String paymentType,
      TextEditingController titleCtrl,
      TextEditingController amountCtrl,
      ) async {
    try {
      isLoading.value = true;

      final expense = TransactionModel(
        id: const Uuid().v4(),
        title: title,
        amount: amount,
        category: category,
        date: date,
        paymentType: paymentType,
      );

      expenses.add(expense);
      expenses.refresh();
      await _repo.addExpense(expense);

      await Flushbar(
        title: "Expense Added",
        message: "$title - ₹${amount.toStringAsFixed(2)} spent!",
        icon: const Icon(Icons.remove_circle, color: Colors.white),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.red.shade500,
        margin: const EdgeInsets.all(10),
        borderRadius: BorderRadius.circular(12),
      ).show(Get.context!);

      titleCtrl.clear();
      amountCtrl.clear();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateExpense(
      String id,
      String title,
      double amount,
      String category,
      String date,
      String paymentType,
      ) async {
    try {
      isLoading.value = true;

      final index = expenses.indexWhere((tx) => tx.id == id);
      if (index == -1) return;

      final updatedExpense = TransactionModel(
        id: id,
        title: title,
        amount: amount,
        category: category,
        date: date,
        paymentType: paymentType,
      );

      await _repo.updateExpense(updatedExpense); // Make sure your repo has updateExpense method
      expenses[index] = updatedExpense;
      expenses.refresh();

      Flushbar(
        title: "Updated",
        message: "Expense record updated successfully.",
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.green,
        margin: const EdgeInsets.all(10),
        borderRadius: BorderRadius.circular(12),
      ).show(Get.context!);
    } finally {
      isLoading.value = false;
    }
  }

// ... loadExpenses() and deleteExpense() remain unchanged

  Future<void> loadExpenses() async {
    try {
      isLoading.value = true;
      expenses.value = await _repo.fetchExpenses();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteExpense(String id) async {
    try {
      isLoading.value = true;

      await _repo.deleteExpense(id);
      expenses.removeWhere((expense) => expense.id == id);

      Flushbar(
        title: "Deleted",
        message: "Expense record has been removed.",
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.red.shade400,
        margin: const EdgeInsets.all(10),
        borderRadius: BorderRadius.circular(12),
      ).show(Get.context!);
    } catch (e) {
      Flushbar(
        title: "Error",
        message: "Failed to delete expense: $e",
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.orange,
        margin: const EdgeInsets.all(10),
        borderRadius: BorderRadius.circular(12),
      ).show(Get.context!);
    } finally {
      isLoading.value = false;
    }
  }
}
