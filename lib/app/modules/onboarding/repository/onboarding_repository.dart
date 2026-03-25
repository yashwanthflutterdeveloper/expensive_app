
import 'package:espensive_manager/app/modules/onboarding/model/onboarding_model.dart';

class OnboardingRepository {
  // Normally fetch from API/local storage
  List<OnboardingModel> fetchSlides() {
    return [
      OnboardingModel(
        image: "assets/onboarding/pic_1.png",
        heading: "Note Down Expenses",
        paragraph: "Daily note your expenses to\nhelp manage money",
      ),
      OnboardingModel(
        image: "assets/onboarding/pic_2.png",
        heading: "Simple Money Management",
        paragraph: "Get your notifications or alert\nwhen you do the over expenses",
      ),
      OnboardingModel(
        image: "assets/onboarding/pic_3.png",
        heading: "Easy to Track and Analyze",
        paragraph: "Tracking your expense help make sure\nyou don't overspend",
      ),
    ];
  }
}
