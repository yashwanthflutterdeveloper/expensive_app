import 'package:get/get.dart';

import '../controllers/reminderdiplay_controller.dart';

class ReminderDisplayBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => ReminderDashboardController(),
    );
  }
}