import 'package:espensive_manager/app/modules/goalspage/controllers/goals_display_controller.dart';
import 'package:get/get.dart';

class GoalsDisplayBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GoalsDisplayController());
  }
}
