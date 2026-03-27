import 'package:espensive_manager/app/modules/auth/controllers/auth_controller.dart';
import 'package:espensive_manager/app/modules/auth/controllers/register_controller.dart';
import 'package:espensive_manager/app/modules/auth/repository/auth_repo.dart';
import 'package:espensive_manager/app/modules/auth/services/auth_service.dart';
import 'package:get/get.dart';

import '../controllers/social_controller.dart';
import '../services/google_services.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    final repo = AuthRepo();
    final service = AuthService(repo: repo);
    Get.put(AuthController(service: service));
    Get.put(RegisterController(service: service));
    Get.put(SocialAuthController(googleService: GoogleAuthService()));
  }
}
