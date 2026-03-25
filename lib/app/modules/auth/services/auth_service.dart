 import 'package:espensive_manager/app/modules/auth/models/loginmodel.dart';
import 'package:espensive_manager/app/modules/auth/repository/auth_repo.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final AuthRepo repo;
  AuthService({required this.repo});

  Future login(String email, String password) async {
    final loginModel = LoginModel(email: email, password: password);
    return await repo.login(loginModel);
  }

  Future register(String email, String password) async {
    final loginModel = LoginModel(email: email, password: password);
    return await repo.register(loginModel);
  }

  Future logout() async {
    await repo.logout();
    await _clearToken();
  }

  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("auth_token", token);
  }

  Future<void> _clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  // ✅ For logged-in users (direct update)
  Future<bool> updatePassword(String newPassword) async {
    try {
      await repo.updatePassword(newPassword);
      return true;
    } catch (e) {
      print("Update password error: $e");
      return false;
    }
  }

  // ✅ For forgot password (email-based)
  Future<bool> resetPasswordByEmail(String email) async {
    try {
      await repo.sendResetPasswordEmail(email);
      return true;
    } catch (e) {
      print("Reset password email error: $e");
      return false;
    }
  }


}
