import 'package:espensive_manager/app/modules/onboarding/controller/onboarding_controller.dart';
import 'package:espensive_manager/app/modules/onboarding/repository/onboarding_repository.dart';
import 'package:espensive_manager/app/modules/onboarding/services/onboarding_service.dart';
import 'package:espensive_manager/app/modules/splash/controller/splash_controller.dart';
import 'package:get/get.dart';

class onboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OnboardingRepository>(() => OnboardingRepository());
    Get.lazyPut<OnboardingService>(() => OnboardingService(repository: Get.find()));
    Get.lazyPut<OnboardingController>(() => OnboardingController(service: Get.find()));
  }
}
