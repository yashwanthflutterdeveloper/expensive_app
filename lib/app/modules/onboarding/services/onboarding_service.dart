import 'package:espensive_manager/app/modules/onboarding/model/onboarding_model.dart';

import '../repository/onboarding_repository.dart';

class OnboardingService {
  final OnboardingRepository repository;

  OnboardingService({required this.repository});

  List<OnboardingModel> getSlides() {
    // You can add additional logic here if needed
    return repository.fetchSlides();
  }
}
