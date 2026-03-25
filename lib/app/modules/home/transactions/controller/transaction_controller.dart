import 'package:espensive_manager/app/modules/home/transactions/controller/transaction_controller.dart' as _repo;
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../savings_page/models/expense_model.dart';
import '../models/transaction_model.dart';
import '../repository/transaction_repo.dart';

class TransactionController extends GetxController {
  final TransactionRepository _repo = TransactionRepository();

  var transactions = <TransactionModel>[].obs;
  var isLoading = false.obs;

  /// Add income or expense
  Future<void> addTransaction({
    required String title,
    required String category,
    required double amount,
    required bool isIncome,
  }) async {
    try {
      isLoading.value = true;
      final transaction = TransactionModel(
        id: const Uuid().v4(),
        title: title,
        category: category,
        amount: amount,
        date: '',
        paymentType: '',
      );

      await _repo.addTransaction(transaction);
      transactions.add(transaction);

      // Show snackbar after adding
      Get.showSnackbar(
        GetSnackBar(
          title: isIncome ? "Income Added" : "Expense Added",
          message: "$title - ₹${amount.toStringAsFixed(2)}",
          snackPosition: SnackPosition.TOP,
          backgroundColor: isIncome ? Colors.green : Colors.red,
          icon: Icon(isIncome ? Icons.add_circle : Icons.remove_circle,
              color: Colors.white),
          duration: const Duration(seconds: 3),
        ),
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Load all transactions
  Future<void> loadTransactions() async {
    isLoading.value = true;
    transactions.value = await _repo.fetchTransactions();
    isLoading.value = false;
  }

  /// Delete a transaction
  Future<void> deleteTransaction(String id) async {
    await _repo.deleteTransaction(id);
    transactions.removeWhere((tx) => tx.id == id);
  }
}

  Future<void> updateTransaction(TransactionModel updatedTx, {
    required String id,
    required String title,
    required String category,
    required double amount,
    required bool isIncome,
  }) async {
    final updatedTx = TransactionModel(
      id: id,
      title: title,
      category: category,
      amount: amount,
      date: DateTime.now().toIso8601String(),
      paymentType: '',
    );

    await _repo.updateTransaction(updatedTx, id: '', title:   '', category: '', amount: 0.0, isIncome: true);

    var transactions;
    final index = transactions.indexWhere((tx) => tx.id == id);
    if (index != -1) {
      transactions[index] = updatedTx;
      transactions.refresh();
    }

    Get.snackbar("Updated", "Transaction updated successfully",
        snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.green);
  }
