import 'package:get/get.dart';
import '../models/middle_dashboard_model.dart';
import '../repository/middle_dashboard_repo.dart';

class MiddleDashboardController extends GetxController {
  final MiddleDashboardRepository repository;

  MiddleDashboardController({required this.repository});

  final currentIndex = 0.obs;
  var cards = <MiddleDashboardCard>[].obs;

  // For indicator dots
  final slides = List.generate(3, (index) => index);

  @override
  void onInit() {
    super.onInit();
    cards.value = repository.getMiddleDashboardCards();
  }

  void onCardTap(int index) {
    currentIndex.value = index;
    print(currentIndex.value);
    final card = cards[index];
    if (card.route != null) {
      Get.toNamed(card.route!);
    }
  }
}
