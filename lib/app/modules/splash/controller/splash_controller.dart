import 'package:espensive_manager/app/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    // Wait a second to show splash (optional)
    await Future.delayed(const Duration(seconds: 1));

    final user = FirebaseAuth.instance.currentUser;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? loggedInSP = prefs.getBool('isLoggedIn');

    if (user != null || (loggedInSP != null && loggedInSP)) {
      // User logged in → Navigate to Home
      Get.offAllNamed(AppRoutes.bottomNav); // or Get.offAll(() => HomePage())
    } else {
      // Not logged in → Navigate to Login
      Get.offAllNamed(AppRoutes.login); // or Get.offAll(() => LoginPage())
    }
  }
}
