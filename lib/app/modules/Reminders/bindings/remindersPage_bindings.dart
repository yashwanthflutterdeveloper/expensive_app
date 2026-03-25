import 'package:espensive_manager/app/modules/Reminders/controllers/reminderpage_controller.dart';
import 'package:get/get.dart';

class ReminderPageBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => ReminderController(),
    );
  }

}