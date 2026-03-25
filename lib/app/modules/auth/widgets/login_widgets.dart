import 'package:espensive_manager/app/modules/auth/controllers/social_controller.dart';
import 'package:espensive_manager/app/modules/auth/widgets/ErrorMessageContainer.dart';
import 'package:espensive_manager/app/modules/auth/widgets/forget_btn.dart';
import 'package:espensive_manager/app/modules/auth/widgets/login_btn.dart';
import 'package:espensive_manager/app/modules/auth/widgets/login_text_field.dart';
import 'package:espensive_manager/app/modules/auth/widgets/signup_nav.dart';
import 'package:espensive_manager/app/widgets/logo_two_lines.dart';
import 'package:espensive_manager/app/widgets/social_login_buttons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';

Widget LoginWidget() {
  final AuthController authController = Get.find<AuthController>();

  // Dummy placeholders (replace with real data after user inputs)
  final String userEmail = "";
  final String userName ="";

  return Column(
    children: [
      const SizedBox(height: 80),
      logoTwoLines(),
      const SizedBox(height: 60),

      // ✅ Show login error messages dynamically
      Obx(() {
        if (authController.loginErrorMessage.value != null) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: ErrorMessageContainer(
              message: authController.loginErrorMessage.value!,
            ),
          );
        }
        return const SizedBox.shrink();
      }),

      // ✅ Login text fields
      LoginTextField(authController),
      const SizedBox(height: 40),

      // ✅ Login button
      LoginBtn(),
      const SizedBox(height: 30),

      // ✅ Forget Password Button (Fixed)
      ForgetBtn(authController, userEmail, userName),
      const SizedBox(height: 20),

      // ✅ OR Divider
      const Center(
        child: Text(
          "or",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),

      const SizedBox(height: 30),

      // ✅ Social Login Buttons
      SocialLoginButtons(),
      const SizedBox(height: 40),

      // ✅ Sign Up Navigation
      SignUpText(),
      const SizedBox(height: 50),
    ],
  );
}
