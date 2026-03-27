import 'package:espensive_manager/app/modules/auth/services/auth_service.dart';
import 'package:espensive_manager/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterController extends GetxController {
  final AuthService service;
  RegisterController({required this.service});

  final isLoading = false.obs;
  final registerErrorMessage = RxnString();

  Future<void> register(String email, String password, String confirmPassword) async {
    if (email.trim().isEmpty || password.trim().isEmpty) {
      registerErrorMessage.value = "Please enter all fields.";
      return;
    }

    if (password != confirmPassword) {
      registerErrorMessage.value = "Passwords do not match.";
      return;
    }

    if (password.length < 8) {
      registerErrorMessage.value = "Password must be at least 8 characters.";
      return;
    }

    try {
      isLoading.value = true;
      registerErrorMessage.value = null;

      final user = await service.register(email, password);

      if (user != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('userEmail', user.email!);

        Get.snackbar(
          "Success",
          "Account Create Successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        Get.offAllNamed(AppRoutes.bottomNav); // Navigate natively
      } else {
        registerErrorMessage.value = "Registration failed.";
      }
    } catch (e) {
      registerErrorMessage.value = "Failed: ${e.toString().replaceAll('Exception: ', '')}";
      debugPrint("Register error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
