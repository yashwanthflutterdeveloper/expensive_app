import 'package:espensive_manager/app/modules/auth/repository/auth_repo.dart';
import 'package:espensive_manager/app/modules/auth/services/auth_service.dart';
import 'package:get/get.dart';
import '../controllers/profile_settings_controller.dart';

class ProfileSettingsBinding extends Bindings {
  @override
  void dependencies() {
    final authService = AuthService(repo: AuthRepo());
    Get.put(ProfileSettingsController(authService: authService));
  }
}
