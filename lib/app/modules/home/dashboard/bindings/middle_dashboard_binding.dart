import 'package:get/get.dart';
import '../repository/middle_dashboard_repo.dart';
import '../controllers/middle_dashboard_controller.dart';

class MiddleDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MiddleDashboardRepository());
    Get.lazyPut(() => MiddleDashboardController(repository: Get.find()));
  }
}
