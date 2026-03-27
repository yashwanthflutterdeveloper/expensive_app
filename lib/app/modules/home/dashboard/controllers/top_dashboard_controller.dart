import 'package:get/get.dart';
import '../../savings_page/controllers/add_income_saving_controller.dart';
import '../../savings_page/controllers/expense_controller.dart';
import '../models/top_dashboard_model.dart';
import '../repository/top_dashboard_repo.dart';

class TopDashboardController extends GetxController {
  final IncomeController incomeController = Get.find();
  final ExpenseController expenseController = Get.find();
  final TopDashboardRepository repository;

  TopDashboardController({required this.repository});

  var selectedIndex = 0.obs;
  var cards = <DashboardCard>[].obs;

  @override
  void onInit() {
    super.onInit();

    // Initialize cards immediately to prevent RangeError when accessed.
    _updateCards();

    // Load data
    incomeController.loadIncomes();
    expenseController.loadExpenses();

    // Update cards whenever incomes or expenses change
    ever(incomeController.incomes, (_) => _updateCards());
    ever(expenseController.expenses, (_) => _updateCards());
  }

  void selectCard(int index) {
    selectedIndex.value = index;
    final card = cards[index];

    Get.toNamed(
      card.route,
      arguments: {
        "type": card.type,
        "title": card.title,
        "amount": card.amount,
        "incomes": incomeController.incomes,
        "expenses": expenseController.expenses,
      },
    );
  }

  void _updateCards() {
    final totalIncome = incomeController.incomes.fold<double>(
        0, (sum, item) => sum + (item.amount ?? 0));
    final totalExpense = expenseController.expenses.fold<double>(
        0, (sum, item) => sum + (item.amount ?? 0));
    final totalSavings = totalIncome - totalExpense;

    cards.value = repository.getCards(
      totalIncome: totalIncome,
      totalExpense: totalExpense,
      totalSavings: totalSavings,
    );
  }
}
