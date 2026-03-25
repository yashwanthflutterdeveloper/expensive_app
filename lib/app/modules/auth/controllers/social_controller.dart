import 'package:espensive_manager/app/modules/auth/services/google_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SocialAuthController extends GetxController {
  final GoogleAuthService googleService;

  SocialAuthController({required this.googleService});

  var isLoading = false.obs;

  Future<void> loginWithGoogle() async {
    try {
      isLoading.value = true;
      final user = await googleService.signInWithGoogle();
      if (user != null) {
        Get.snackbar("Success", "Logged in as ${user.email}");
        Get.offNamed("/bottom_nav"); // Navigate to bottom_nav page
      }
    } catch (e) {
      Get.snackbar("Error", e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
