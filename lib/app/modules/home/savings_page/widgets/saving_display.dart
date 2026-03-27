import 'package:espensive_manager/app/modules/home/savings_page/widgets/expenselist_widget.dart';
import 'package:espensive_manager/app/modules/home/transactions/views/transactionlistwidget.dart';
import 'package:espensive_manager/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/add_income_saving_controller.dart';
import '../controllers/expense_controller.dart';
import 'AddTransaction_Page.dart';
import 'incomelist_widget.dart';

enum TransactionType {
  income,
  expense,
}

class SavingDisplayPage extends StatelessWidget {
  SavingDisplayPage({super.key});

  final IncomeController incomeController = Get.find();
  final ExpenseController expenseController = Get.find();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Load data after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      incomeController.loadIncomes();
      expenseController.loadExpenses();
    });

    return Scaffold(
      appBar: AppBar(title: const Text("Savings Overview")),
      body: Column(
        children: [
          /// Add Income & Expense Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                width: screenWidth * 0.38,
                height: 100,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () => Get.to(() => AddTransactionPage(
                    type: TransactionType.income,
                  )),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.account_balance_wallet_outlined,
                          size: 32, color: Colors.white),
                      SizedBox(height: 8),
                      Text("Add Income",
                          style:
                          TextStyle(fontSize: 16, color: Colors.white)),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: screenWidth * 0.38,
                height: 100,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () => Get.to(() => AddTransactionPage(
                    type: TransactionType.expense,
                  )),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.account_balance_wallet_rounded,
                          size: 32, color: Colors.white),
                      SizedBox(height: 8),
                      Text("Add Expense",
                          style:
                          TextStyle(fontSize: 16, color: Colors.white)),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// Transaction overview section
      Expanded(
        child: Container(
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
          child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TransactionListWidget(),
          const SizedBox(height: 30),
                  ],
              ),
          ),
        ),
      ),
          // You can also add IncomeListWidget() and ExpenseListWidget() if needed
          // IncomeListWidget(),
          // ExpenseListWidget()
        ],
      ),
    );
  }
}
