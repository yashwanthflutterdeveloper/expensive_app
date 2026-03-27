import 'package:espensive_manager/app/modules/home/dashboard/views/dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:espensive_manager/app/modules/auth/repository/auth_repo.dart';
import 'package:espensive_manager/app/modules/auth/services/auth_service.dart';
import 'package:espensive_manager/app/modules/bottom_nav/controllers/bottom_nav_controllers.dart';
import 'package:espensive_manager/app/modules/profile_settings/controllers/profile_settings_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Obx(() {
              final profileCtrl = Get.isRegistered<ProfileSettingsController>() 
                  ? Get.find<ProfileSettingsController>() 
                  : Get.put(ProfileSettingsController(authService: AuthService(repo: AuthRepo())));

              final name = profileCtrl.userName.value.isEmpty ? "User" : profileCtrl.userName.value;
              return Text(
                "Hi 👋 $name",
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              );
            }),
            GestureDetector(
              onTap: () {
                if (Get.isRegistered<BottomNavController>()) {
                  Get.find<BottomNavController>().changeTab(4);
                }
              },
              child: Image.asset("assets/icons/profile_image.png", height: 40, width: 40),
            ),
          ],
        ),
      ),
      body: const DashboardPage(),
    );
  }
}
