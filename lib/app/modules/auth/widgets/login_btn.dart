import 'package:espensive_manager/app/modules/auth/controllers/auth_controller.dart';
import 'package:espensive_manager/app/routes/app_routes.dart';
import 'package:espensive_manager/app/widgets/costom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login_text_field.dart';

final AuthController authController = Get.find<AuthController>();

final usernameController = TextEditingController();
final passwordController = TextEditingController();

Widget LoginBtn() {
  return Obx(
        () => authController.isLoading.value
        ? const CircularProgressIndicator()
        : CustomButton(
      text: "LOGIN",
      height: 50,
      width: 400,
      textSize: 18,
      onPressed: () async {
        final email = usernameController.text.trim();
        final password = passwordController.text.trim();

        // Call login
        await authController.login(email, password);

        // Navigate to bottomnav if logged in
        final loggedIn = await authController.service.isLoggedIn();
        if (loggedIn) {
          Get.offNamed(AppRoutes.bottomNav); // navigate to bottom nav
        }
      },
    ),
  );
}
