import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import 'forget_page.dart'; // create or adjust path as needed

Widget ForgetBtn(AuthController controller, String email, String name) {
  return GestureDetector(
    onTap: () {
      Get.to(() => ForgotPasswordPage(
        controller: controller,
        email: email,
        name: name,
      ));
    },
    child: const Text(
      "FORGOT PASSWORD?",
      style: TextStyle(
        color: Colors.blue,
        fontWeight: FontWeight.w600,
        decoration: TextDecoration.underline,
      ),
    ),
  );
}
