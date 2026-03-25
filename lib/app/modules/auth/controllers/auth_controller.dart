import 'package:espensive_manager/app/modules/auth/services/auth_service.dart';
import 'package:espensive_manager/app/routes/app_routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Enum to track text field state
enum TextFieldState { normal, error, success }

class AuthController extends GetxController {
  final AuthService service;
  AuthController({required this.service});

  /// Reactive variables
  final isLoading = false.obs;
  final isLoggedIn = false.obs;
  final loginErrorMessage = RxnString();
  final fieldState = TextFieldState.normal.obs; // normal, error, success

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  /// ✅ Check if user already logged in
  Future<void> checkLoginStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      isLoggedIn.value = prefs.getBool('isLoggedIn') ?? false;
      if (isLoggedIn.value) {
        Get.offAllNamed("/bottonnav");
      }
    } catch (e) {
      debugPrint("Error checking login status: $e");
    }
  }

  /// ✅ Handle login
  Future<void> login(String email, String password) async {
    if (email.trim().isEmpty || password.trim().isEmpty) {
      loginErrorMessage.value = "Please enter your credentials.";
      fieldState.value = TextFieldState.error;
      return;
    }

    try {
      isLoading.value = true;
      loginErrorMessage.value = null;
      fieldState.value = TextFieldState.normal;

      final user = await service.login(email, password);

      if (user != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('userEmail', user.email);

        isLoggedIn.value = true;
        fieldState.value = TextFieldState.success;

        Get.snackbar(
          "Success",
          "Logged in as ${user.email}",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        Get.offAllNamed(AppRoutes.bottomNav);
      } else {
        loginErrorMessage.value = "Incorrect username or password.";
        fieldState.value = TextFieldState.error;
      }
    } catch (e) {
      loginErrorMessage.value = "Invalid username or password.";
      fieldState.value = TextFieldState.error;
      debugPrint("Login error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// ✅ Logout user
  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      isLoggedIn.value = false;

      Get.snackbar(
        "Logged Out",
        "You have successfully logged out.",
        backgroundColor: Colors.blueGrey,
        colorText: Colors.white,
      );

      Get.offAllNamed("/login");
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to log out: $e",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }

  Future<void> resetPassword({
    required String email,
    required String name,
    required String newPassword,
    required String confirmPassword,
  }) async {
    if (newPassword.trim().isEmpty || confirmPassword.trim().isEmpty) {
      Get.snackbar("Error", "Please enter both password fields.",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }

    if (newPassword != confirmPassword) {
      Get.snackbar("Error", "Passwords do not match.",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }

    if (newPassword.length < 8) {
      Get.snackbar("Weak Password",
          "Password must be at least 8 characters long.",
          backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }

    final hasNumberOrSymbol =
    RegExp(r'[0-9!@#\$%^&*(),.?":{}|<>]').hasMatch(newPassword);
    if (!hasNumberOrSymbol) {
      Get.snackbar("Weak Password",
          "Password must contain at least one number or symbol.",
          backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }

    try {
      isLoading.value = true;
      final currentUser = FirebaseAuth.instance.currentUser;
      bool success = false;

      if (currentUser != null && currentUser.email == email) {
        // ✅ Update directly if logged in
        success = await service.updatePassword(newPassword);
      } else {
        // ✅ If not logged in, send reset email
        success = await service.resetPasswordByEmail(email);
      }

      if (success) {
        Get.snackbar("Success",
            currentUser != null
                ? "Password updated successfully."
                : "Password reset email sent to $email.",
            backgroundColor: Colors.green, colorText: Colors.white);
        Get.offAllNamed("/login");
      } else {
        Get.snackbar("Error", "Failed to update password. Try again.",
            backgroundColor: Colors.redAccent, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  /// Check if the email exists in the system

}




