import 'package:espensive_manager/app/modules/bottom_nav/controllers/bottom_nav_controllers.dart';
import 'package:get/get.dart';

class BottomNavBarBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => BottomNavController(),);
  }

}