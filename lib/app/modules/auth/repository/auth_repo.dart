import 'package:espensive_manager/app/modules/auth/models/loginmodel.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepo {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ✅ LOGIN
  Future<User?> login(LoginModel loginModel) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: loginModel.email,
        password: loginModel.password,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message);
    }
  }

  // ✅ REGISTER
  Future<User?> register(LoginModel loginModel) async {
    try {
      UserCredential userCredential =
      await _auth.createUserWithEmailAndPassword(
        email: loginModel.email,
        password: loginModel.password,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message);
    }
  }

  // ✅ LOGOUT
  Future<void> logout() async {
    await _auth.signOut();
  }

  // ✅ UPDATE PASSWORD (for signed-in users)
  Future<void> updatePassword(String newPassword) async {
    try {
      final user = _auth.currentUser;

      if (user != null) {
        await user.updatePassword(newPassword);
      } else {
        throw Exception("No user is currently signed in.");
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        throw Exception("User must reauthenticate before updating password.");
      } else {
        throw Exception("Failed to update password: ${e.message}");
      }
    }
  }

  // ✅ SEND PASSWORD RESET EMAIL (for forgot password flow)
  Future<void> sendResetPasswordEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw Exception("Failed to send reset email: ${e.message}");
    }
  }

}
