import 'package:espensive_manager/app/modules/onboarding/model/onboarding_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/onboarding_service.dart';
import 'package:carousel_slider/carousel_slider.dart';

class OnboardingController extends GetxController {
  final OnboardingService service;

  OnboardingController({required this.service});

  // Slides list
  late final List<OnboardingModel> slides;

  // Current index for carousel
  var currentIndex = 0.obs;
  final CarouselSliderController carouselController = CarouselSliderController();

  @override
  void onInit() {
    super.onInit();
    slides = service.getSlides();
  }

  void changeIndex(int index) {
    currentIndex.value = index;
  }
}
