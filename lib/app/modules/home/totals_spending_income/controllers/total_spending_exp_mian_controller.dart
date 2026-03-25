import 'package:espensive_manager/app/modules/home/transactions/models/transaction_model.dart' hide TransactionModel;
import 'package:get/get.dart';

import '../../savings_page/controllers/add_income_saving_controller.dart';
import '../../savings_page/controllers/expense_controller.dart';
import '../../savings_page/models/add_icome_saving_model.dart';
import '../../savings_page/models/expense_model.dart';

class DashboardDetailController extends GetxController {
  final IncomeController incomeController = Get.find<IncomeController>();
  final ExpenseController expenseController = Get.find<ExpenseController>();

  RxInt currentTab = 0.obs;

  RxList<TransactionModel> get incomeData => incomeController.incomes;
  RxList<TransactionModel> get expenseData => expenseController.expenses;

  List<String> get incomeCategories =>
      incomeController.incomes.map((e) => e.category).toSet().toList();

  List<String> get expenseCategories =>
      expenseController.expenses.map((e) => e.category).toSet().toList();

  void loadData(Map args) {
    final title = (args['title'] ?? '').toString().toLowerCase();
    if (title == 'income') {
      incomeController.loadIncomes();
    } else if (title == 'expenses') {
      expenseController.loadExpenses();
    }
  }
}
