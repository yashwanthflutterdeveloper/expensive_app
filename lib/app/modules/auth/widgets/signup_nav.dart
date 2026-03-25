import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget SignUpText() {
  return RichText(
    text: TextSpan(
      text: "Don't have an account? ",
      style: const TextStyle(
        color: Colors.black,
        fontSize: 16,
      ),
      children: [
        TextSpan(
          text: "Register here",
          style: const TextStyle(
            color: Colors.blue,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              // Navigate to signup page
              Get.toNamed("/signup"); // replace with your signup route
            },
        ),
      ],
    ),
  );
}
