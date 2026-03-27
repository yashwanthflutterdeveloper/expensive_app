import 'package:espensive_manager/app/modules/home/transactions/widgets/icon_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../savings_page/controllers/add_income_saving_controller.dart';
import '../../savings_page/controllers/expense_controller.dart';
import '../../savings_page/widgets/AddTransaction_Page.dart';
import '../../savings_page/widgets/saving_display.dart';

/// Main widget combining header and transaction list
class TransactionListWidget extends StatelessWidget {
  final IncomeController incomeController = Get.put(IncomeController());
  final ExpenseController expenseController = Get.put(ExpenseController());

  TransactionListWidget({super.key});

  void navigateToFullScreen(BuildContext context, List<_TransactionItem> transactions) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FullScreenTransactionPage(transactions: transactions),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final incomes = List.of(incomeController.incomes);
      final expenses = List.of(expenseController.expenses);

      final allTransactions = [
        ...incomes.map((i) => _TransactionItem(
          id: i.id,
          title: i.title,
          category: i.category,
          amount: i.amount,
          dateTime: DateTime.parse(i.date),
          paymentType: i.paymentType,
          isIncome: true,
        )),
        ...expenses.map((e) => _TransactionItem(
          id: e.id,
          title: e.title,
          category: e.category,
          amount: e.amount,
          dateTime: DateTime.parse(e.date),
          paymentType: e.paymentType,
          isIncome: false,
        )),
      ];

      if (allTransactions.isEmpty) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text("No transactions added yet"),
          ),
        );
      }

      allTransactions.sort((a, b) => b.dateTime.compareTo(a.dateTime));

      return Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TransactionListHeader(
              onMenuPressed: () => navigateToFullScreen(context, allTransactions),
            ),
            const SizedBox(height: 10),
            TransactionList(transactions: allTransactions),
          ],
        ),
      );
    });
  }
}

/// Header with title and icon
class TransactionListHeader extends StatelessWidget {
  final VoidCallback onMenuPressed;

  const TransactionListHeader({super.key, required this.onMenuPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Latest Entries",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        IconButton(
          onPressed: onMenuPressed,
          icon: Container(
            width: 40,
            height: 35,
            decoration: BoxDecoration(
              color: Get.isDarkMode ? Colors.grey[850] : const Color(0xffF5F6F7),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Get.isDarkMode ? Colors.white24 : const Color(0xffB0B8BF), width: 0.8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: SvgPicture.asset("assets/icons/dots.svg", width: 25),
            ),
          ),
        ),
      ],
    );
  }
}

/// Transaction list preview
class TransactionList extends StatelessWidget {
  final List<_TransactionItem> transactions;

  const TransactionList({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final tx = transactions[index];
        final formattedDate = DateFormat('dd-MMM-yyyy').format(tx.dateTime);
        final iconPath = IconCategory.getIcon(tx.category);

        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          leading: SvgPicture.asset(iconPath, width: 35, height: 35),
          title: Text(tx.title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(formattedDate, style: TextStyle(color: Get.isDarkMode ? Colors.white60 : const Color(0xFF6B7580))),
          trailing: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "${tx.isIncome ? '+' : '-'} ₹${tx.amount.toStringAsFixed(2)}",
                style: TextStyle(
                  color: tx.isIncome ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              Text(tx.paymentType, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        );
      },
    );
  }
}

/// Full-screen detailed transaction view
class FullScreenTransactionPage extends StatelessWidget {
  const FullScreenTransactionPage({super.key, required List<_TransactionItem> transactions});

  @override
  Widget build(BuildContext context) {
    final incomeController = Get.find<IncomeController>();
    final expenseController = Get.find<ExpenseController>();

    return Scaffold(
      appBar: AppBar(title: const Text("All Transactions")),
      body: Obx(() {
        final allTransactions = [
          ...incomeController.incomes.map((i) => _TransactionItem(
            id: i.id,
            title: i.title,
            category: i.category,
            amount: i.amount,
            dateTime: DateTime.parse(i.date),
            paymentType: i.paymentType,
            isIncome: true,
          )),
          ...expenseController.expenses.map((e) => _TransactionItem(
            id: e.id,
            title: e.title,
            category: e.category,
            amount: e.amount,
            dateTime: DateTime.parse(e.date),
            paymentType: e.paymentType,
            isIncome: false,
          )),
        ];

        if (allTransactions.isEmpty) {
          return const Center(child: Text("No transactions available"));
        }

        allTransactions.sort((a, b) => b.dateTime.compareTo(a.dateTime));

        return ListView.separated(
          itemCount: allTransactions.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final tx = allTransactions[index];
            final formattedDate = DateFormat('dd-MMM-yyyy').format(tx.dateTime);
            final iconPath = IconCategory.getIcon(tx.category);

            return ListTile(
              leading: SvgPicture.asset(iconPath, width: 35, height: 35),
              title: Text(tx.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(formattedDate, style: TextStyle(color: Get.isDarkMode ? Colors.white60 : const Color(0xFF6B7580))),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "${tx.isIncome ? '+' : '-'} ₹${tx.amount.toStringAsFixed(2)}",
                        style: TextStyle(
                          color: tx.isIncome ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(tx.paymentType, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_horiz),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    onSelected: (value) => _handlePopupSelection(value, tx, context),
                    itemBuilder: (context) => [
                      PopupMenuItem(value: 'edit', child: Row(children: [Icon(Icons.edit, color: Colors.blue), SizedBox(width: 8), Text("Edit")])),
                      PopupMenuItem(value: 'delete', child: Row(children: [Icon(Icons.delete, color: Colors.red), SizedBox(width: 8), Text("Delete")])),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }

  void _handlePopupSelection(String value, _TransactionItem tx, BuildContext context) {
    if (value == 'edit') {
      Get.to(() => AddTransactionPage(
        type: tx.isIncome ? TransactionType.income : TransactionType.expense,
      ), arguments: {
        "id": tx.id,
        "title": tx.title,
        "amount": tx.amount,
        "category": tx.category,
        "date": tx.dateTime.toIso8601String(),
        "paymentType": tx.paymentType,
        "isIncome": tx.isIncome,
      });
    } else if (value == 'delete') {
      _showDeleteConfirmation(context, tx.id, tx.isIncome);
    }
  }

  void _showDeleteConfirmation(BuildContext context, dynamic id, bool isIncome) {
    Get.dialog(
      AlertDialog(
        title: const Text("Delete Transaction"),
        content: const Text("Are you sure you want to delete this transaction?"),
        actions: [
          TextButton(onPressed: Get.back, child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Get.back();
              if (isIncome) {
                await Get.find<IncomeController>().deleteIncome(id);
              } else {
                await Get.find<ExpenseController>().deleteExpense(id);
              }
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }
}

/// Internal helper class
class _TransactionItem {
  final dynamic id;
  final String title;
  final String category;
  final double amount;
  final DateTime dateTime;
  final bool isIncome;
  final String paymentType;

  _TransactionItem({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.dateTime,
    required this.isIncome,
    required this.paymentType,
  });
}
