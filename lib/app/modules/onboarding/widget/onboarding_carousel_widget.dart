import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/onboarding_controller.dart';

/// Carousel slide widget
class OnboardingSlide extends StatelessWidget {
  final String image;
  final String heading;
  final String paragraph;

  const OnboardingSlide({
    super.key,
    required this.image,
    required this.heading,
    required this.paragraph,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Increase image height & width
            Image.asset(
              image,
              height: 200, // increased height
              width: 200,  // added width
              fit: BoxFit.cover,
            ),
            SizedBox(height: 30),
            Text(
              heading,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              paragraph,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// Indicator dots widget
class OnboardingIndicator extends StatelessWidget {
  final OnboardingController controller;

  const OnboardingIndicator({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(controller.slides.length, (idx) {
          return Container(
            width: controller.currentIndex.value == idx ? 30 : 8,
            height: controller.currentIndex.value == idx ? 10 : 8,
            margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              color: controller.currentIndex.value == idx
                  ? Colors.blue
                  : Colors.grey,
            ),
          );
        }),
      ),
    );
  }
}
