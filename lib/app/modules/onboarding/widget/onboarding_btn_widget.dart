import 'package:espensive_manager/app/widgets/costom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/onboarding_controller.dart';

Widget onboardingBtnWidget(OnboardingController controller) {
  return CustomButton(
    text: "Let's go",
    height: 50,
    width: 400,
    textSize: 18,
    onPressed: () {
      // Move to last slide
      controller.carouselController.animateToPage(
        controller.slides.length - 1,
      );

      // Then go to login
      Future.delayed(const Duration(milliseconds: 400), () {
        Get.offNamed("/login"); // replace with your route name
      });
    },
  );
}
