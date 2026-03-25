import 'package:espensive_manager/app/modules/home/goals/controllers/addgoals_controller.dart';
import 'package:get/get.dart';

class GoalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GoalController(),);
  }
}
