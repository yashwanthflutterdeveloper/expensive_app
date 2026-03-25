import 'package:espensive_manager/app/modules/home/savings_page/controllers/add_income_saving_controller.dart';
import 'package:get/get.dart';

class IncomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(IncomeController());
  }
}
