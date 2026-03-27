import 'package:espensive_manager/app/modules/Reminders/views/reminderpage.dart';
import 'package:espensive_manager/app/modules/bottom_nav/controllers/bottom_nav_controllers.dart';
import 'package:espensive_manager/app/modules/home/notification/controllers/notification_controller.dart';
import 'package:espensive_manager/app/modules/home/notification/views/notification_list_widget.dart';
import 'package:espensive_manager/app/modules/home/views/home_page.dart';
import 'package:espensive_manager/app/modules/profile_settings/views/profile_settings_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../goalspage/views/goals_dispaly_page.dart';
import '../../home/goals/views/addgoals.dart';

// Import your pages

class BottomNavScreen extends StatelessWidget {
  BottomNavScreen({super.key});

  final BottomNavController controller = Get.find<BottomNavController>();
  final NotificationController notificationCtlr = Get.put(NotificationController());

  final List<Widget> pages = [
    HomePage(),
    GoalsPage(),
    AddGoalPage(),
    NotificationPage(),
    ProfileSettingsView()
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() =>
        Scaffold(
          body: pages[controller.selectedIndex.value],
          backgroundColor: Colors.transparent,
          // Place BottomNavigationBar directly here
          bottomNavigationBar: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.transparent,
                      blurRadius: 6,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: BottomNavigationBar(
                  currentIndex: controller.selectedIndex.value,
                  onTap: controller.changeTab,
                  type: BottomNavigationBarType.fixed,
                  selectedItemColor: Colors.blue,
                  unselectedItemColor: Colors.grey,
                  showUnselectedLabels: true,
                  items: [
                    BottomNavigationBarItem(
                        icon: controller.selectedIndex.value ==0 ?  SvgPicture.asset(('assets/icons/home_blue.svg')) : SvgPicture.asset(('assets/icons/home-grey.svg')), label: "",),
                    BottomNavigationBarItem(
                        icon:controller.selectedIndex.value ==1 ?  SvgPicture.asset(('assets/icons/goals_blue.svg'),) : SvgPicture.asset(('assets/icons/task.svg')), label: ""),
                    BottomNavigationBarItem(
                        icon: SizedBox.shrink(), label: ""),
                    // Empty placeholder for FAB
                    BottomNavigationBarItem(
                        icon: controller.selectedIndex.value ==3 ?  SvgPicture.asset(('assets/icons/notification-blue.svg')) : SvgPicture.asset(('assets/icons/notification.svg')), label: ""),
                    BottomNavigationBarItem(
                        icon: controller.selectedIndex.value ==4 ?  SvgPicture.asset(('assets/icons/setting-blue.svg')) : SvgPicture.asset(('assets/icons/setting.svg')), label: ""),
                  ],
                ),
              ),

              // Floating "Add" button
              Positioned(
                bottom: 10, // adjust based on your navbar height
                left: MediaQuery
                    .of(context)
                    .size
                    .width / 2-45, // center horizontally
                child: GestureDetector(
                  onTap: () => controller.changeTab(2),
                  // navigate to AddTaskPage
                  child: Container(
                    width: 80,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
