import 'package:espensive_manager/app/widgets/logo_two_lines.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/splash_controller.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure SplashController is initialized
    final controller = Get.put(SplashController());

    return Scaffold(
      body: Center(child: logoTwoLines()),
    );
  }
}
