import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:another_flushbar/flushbar.dart';
import '../../transactions/models/transaction_model.dart';
import '../models/expense_model.dart';
import '../repository/add_income_saving_repo.dart';

class IncomeController extends GetxController {
  final IncomeRepository _repo = IncomeRepository();

  var incomes = <TransactionModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadIncomes();
  }

  /// Add income
  Future<void> addIncome(
      String title,
      double amount,
      String category,
      String dateTime,
      String paymentType,
      TextEditingController titleCtrl,
      TextEditingController amountCtrl,
      ) async {
    try {
      isLoading.value = true;

      final income = TransactionModel(
        id: const Uuid().v4(),
        title: title,
        amount: amount,
        category: category,
        paymentType: paymentType,
        date: dateTime,
      );

      incomes.add(income);
      incomes.refresh();
      await _repo.addIncome(income);

      await Flushbar(
        flushbarPosition: FlushbarPosition.TOP,
        title: "Income Added",
        message: "$title - ₹${amount.toStringAsFixed(2)} saved!",
        icon: const Icon(Icons.check_circle, color: Colors.white),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.green,
        margin: const EdgeInsets.all(10),
        borderRadius: BorderRadius.circular(12),
      ).show(Get.context!);

      titleCtrl.clear();
      amountCtrl.clear();
    } finally {
      isLoading.value = false;
    }
  }

  /// Update income
  Future<void> updateIncome(
      String id,
      String title,
      double amount,
      String category,
      String dateTime,
      String paymentType,
      ) async {
    try {
      isLoading.value = true;

      final index = incomes.indexWhere((tx) => tx.id == id);
      if (index == -1) return;

      final updatedIncome = TransactionModel(
        id: id,
        title: title,
        amount: amount,
        category: category,
        paymentType: paymentType,
        date: dateTime,
      );

      await _repo.updateIncome(updatedIncome);
      incomes[index] = updatedIncome;
      incomes.refresh();

      Flushbar(
        title: "Updated",
        message: "Income record updated successfully.",
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.green,
        margin: const EdgeInsets.all(10),
        borderRadius: BorderRadius.circular(12),
      ).show(Get.context!);
    } finally {
      isLoading.value = false;
    }
  }

  /// Load all incomes
  Future<void> loadIncomes() async {
    try {
      isLoading.value = true;
      incomes.value = await _repo.fetchIncomes();
    } finally {
      isLoading.value = false;
    }
  }

  /// Delete income
  Future<void> deleteIncome(String id) async {
    try {
      isLoading.value = true;

      await _repo.deleteIncome(id);
      incomes.removeWhere((income) => income.id == id);

      Flushbar(
        title: "Deleted",
        message: "Income record has been removed.",
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.red.shade400,
        margin: const EdgeInsets.all(10),
        borderRadius: BorderRadius.circular(12),
      ).show(Get.context!);
    } finally {
      isLoading.value = false;
    }
  }
}
