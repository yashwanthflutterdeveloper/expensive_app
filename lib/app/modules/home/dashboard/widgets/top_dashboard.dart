import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/top_dashboard_controller.dart';
import 'dashboard_card_widget.dart';

class TopDashboard extends StatelessWidget {
  TopDashboard({super.key});

  final TopDashboardController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return  Container(
        color: Colors.transparent,
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Obx(
              () => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: List.generate(controller.cards.length, (index) {
                final card = controller.cards[index];
                return DashboardCardWidget(
                  card: card,
                  isSelected: controller.selectedIndex.value == index,
                  onTap: () => controller.selectCard(index),
                );
              }),
            ),
          ),
        ),
    );
  }

}
