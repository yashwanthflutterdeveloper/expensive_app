import 'package:espensive_manager/app/modules/onboarding/widget/onboarding_btn_widget.dart';
import 'package:espensive_manager/app/modules/onboarding/widget/onboarding_logo.dart';
import 'package:espensive_manager/app/modules/onboarding/widget/onboarding_carousel_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../controller/onboarding_controller.dart';

class OnboardingPage extends GetView<OnboardingController> {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Logo with padding instead of fixed height
            Padding(
              padding: const EdgeInsets.only(top: 100.0, bottom: 10),
              child: onboardingLogo(),
            ),

            // Carousel takes remaining space
            Expanded(
              child: CarouselSlider.builder(
                carouselController: controller.carouselController,
                itemCount: controller.slides.length,
                itemBuilder: (context, index, realIndex) {
                  final slide = controller.slides[index];
                  return OnboardingSlide(
                    image: slide.image,
                    heading: slide.heading,
                    paragraph: slide.paragraph,
                  );
                },
                options: CarouselOptions(
                  height: 400,
                  viewportFraction: 1,
                  enlargeCenterPage: false,
                  enableInfiniteScroll: false,
                  onPageChanged: (index, reason) {
                    controller.changeIndex(index);
                  },
                ),
              ),
            ),

            // Indicators
            OnboardingIndicator(controller: controller),

            // Button
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: onboardingBtnWidget(controller),
            ),
            SizedBox(height: 60,)
          ],
        ),
      ),
    );
  }
}
