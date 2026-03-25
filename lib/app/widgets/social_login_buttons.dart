import 'package:espensive_manager/app/modules/auth/controllers/social_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget SocialLoginButtons() {
  return Column(
    children: [
      // Google Sign-In Button
      OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(350, 55),
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // Button shape
            side: const BorderSide(color: Color(0xFFF5F6F7), width: 1), // Border
          ),
          elevation: 3,
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        icon: Image.asset("assets/icons/google_icon.png", height: 28, width: 28),
        label: const Text("CONNECT WITH GOOGLE"),
        onPressed: () => Get.find<SocialAuthController>().loginWithGoogle(),
      ),
      const SizedBox(height: 16),

      // Apple Sign-In Button
      OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(350, 55),
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Colors.grey, width: 1),
          ),
          elevation: 3,
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        icon: Image.asset("assets/icons/apple_icon.png", height: 28, width: 28),
        label: const Text("CONNECT WITH APPLE"),
        onPressed: () {
          // Call Apple login function here
        },
      ),
    ],
  );
}
