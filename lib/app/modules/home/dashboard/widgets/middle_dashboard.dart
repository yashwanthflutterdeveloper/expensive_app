import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/middle_dashboard_controller.dart';
import '../models/middle_dashboard_model.dart';
import '../repository/middle_dashboard_repo.dart';
import '../widgets/middle_dashboard_card_widget.dart';

class MiddleDashboardView extends StatelessWidget {
  MiddleDashboardView({super.key});

  // ✅ Inject controller with repository dependency
  final MiddleDashboardController controller = Get.put(
    MiddleDashboardController(repository: MiddleDashboardRepository()),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        // ✅ Cards Row
        Obx(
              () => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(controller.cards.length, (index) {
                final card = controller.cards[index];
                final isSelected = controller.currentIndex.value == index;

                return MiddleDashboardCardWidget(
                  card: card,
                  isSelected: isSelected,
                  onTap: () => controller.onCardTap(index),
                );
              }),
            ),
          ),
        ),

        // ✅ Bottom Indicator Bar
        Obx(
              () => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(controller.slides.length, (idx) {
              final isActive = controller.currentIndex.value == idx;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 30,
                height: 5,
                margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
                decoration: BoxDecoration(
                  color: isActive ? Colors.blueAccent : Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(8),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
