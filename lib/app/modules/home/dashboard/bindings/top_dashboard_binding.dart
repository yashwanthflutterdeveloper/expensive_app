// lib/app/modules/home/dashboard/bindings/top_dashboard_binding.dart
import 'package:espensive_manager/app/modules/home/dashboard/controllers/top_dashboard_controller.dart';
import 'package:espensive_manager/app/modules/home/dashboard/repository/top_dashboard_repo.dart';
import 'package:espensive_manager/app/modules/home/savings_page/controllers/add_income_saving_controller.dart';
import 'package:espensive_manager/app/modules/home/savings_page/controllers/expense_controller.dart';
import 'package:get/get.dart';

class TopDashboardBinding extends Bindings {
  @override
  void dependencies() {
    // Make sure these are available first
    Get.lazyPut<IncomeController>(() => IncomeController());
    Get.lazyPut<ExpenseController>(() => ExpenseController());

    // Repository
    Get.lazyPut<TopDashboardRepository>(() => TopDashboardRepository());

    // Controller with repository injected
    Get.lazyPut<TopDashboardController>(
          () => TopDashboardController(repository: Get.find<TopDashboardRepository>()),
    );
  }
}
