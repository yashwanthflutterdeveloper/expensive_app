import 'package:espensive_manager/app/modules/home/totals_spending_income/controllers/total_spending_exp_mian_controller.dart';
import 'package:get/get.dart';

class Totalbinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() =>DashboardDetailController(),
    );
  }

}