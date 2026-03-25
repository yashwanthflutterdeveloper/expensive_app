import 'package:espensive_manager/app/modules/home/dashboard/views/dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<void> _logout() async {
    try {
      // Firebase logout
      await FirebaseAuth.instance.signOut();

      // Clear SharedPreferences login flag
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', false);

      // Navigate to login page and remove all previous routes
      Get.offAllNamed("/login");
    } catch (e) {
      Get.snackbar(
        "Error",
        "Logout failed: ${e.toString()}",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Overview",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                // Profile Image
                Image.asset("assets/icons/profile_image.png", height: 40, width: 40),
                const SizedBox(width: 10),
                // Logout Button
                IconButton(
                  icon: const Icon(Icons.logout),
                  tooltip: "Logout",
                  onPressed: _logout,
                ),
              ],
            ),
          ],
        ),
      ),
      body: const DashboardPage(),
    );
  }
}
