import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../../../widgets/costom_text_field.dart';

class ForgotPasswordPage extends StatefulWidget {
  final AuthController controller;

  const ForgotPasswordPage({Key? key, required this.controller, required String email, required String name})
      : super(key: key);

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final emailController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool _isView = false;
  bool _isConfirmView = false;

  @override
  void initState() {
    super.initState();
    newPasswordController.addListener(() {
      setState(() {}); // triggers UI rebuild for live validation
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reset Password")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            SizedBox(height: 20,),
            Text("Create Your New Password",style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w500
            ),),
            Text("Your new password must be different from previous password.", style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 20
            ),),
            // ✅ Email input
            SizedBox(height: 20,),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Email",
                style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 15),
              ),),
            SizedBox(height: 10,),
            CustomTextField(
              label: 'Email',
              hint: 'Enter your registered email',
              controller: emailController,
              prefixIcon: const Icon(Icons.email, color: Colors.blue),
              width: 420,
            ),
            const SizedBox(height: 20),

            // ✅ New Password input
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "New password",
                style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 15),
              ),),
            SizedBox(height: 10,),
            CustomTextField(
              label: "New Password",
              hint: "Enter new password",
              controller: newPasswordController,
              isPassword: !_isView,
              suffixIcon: IconButton(
                icon:
                Icon(_isView ? Icons.visibility : Icons.visibility_off),
                onPressed: () => setState(() => _isView = !_isView),
              ),
              width: 420,
            ),
            const SizedBox(height: 20),

            // ✅ Confirm Password input
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Confirm Password",
                style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 15),
              ),),
            SizedBox(height: 10,),
            CustomTextField(
              label: "Re-enter Password",
              hint: "Re-enter new password",
              controller: confirmPasswordController,
              isPassword: !_isConfirmView,
              suffixIcon: IconButton(
                icon: Icon(
                    _isConfirmView ? Icons.visibility : Icons.visibility_off),
                onPressed: () => setState(() => _isConfirmView = !_isConfirmView),
              ),
              width: 420,
            ),
            const SizedBox(height: 30),

            // ✅ Live Password Rules
            _PasswordRules(
              password: newPasswordController.text,
              email: emailController.text,
              name: emailController.text.split('@')[0],
            ),

            SizedBox(height: 20,),
            // ✅ Reset Password Button
            ElevatedButton(
              onPressed: () {
                final email = emailController.text.trim();
                final name = email.split('@')[0]; // example: username part
                widget.controller.resetPassword(
                  email: email,
                  name: name,
                  newPassword: newPasswordController.text,
                  confirmPassword: confirmPasswordController.text,
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(420, 50),
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))
              ),
              child: const Text(
                "Reset Password",
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}

class _PasswordRules extends StatelessWidget {
  final String password;
  final String email;
  final String name;

  const _PasswordRules({
    Key? key,
    required this.password,
    required this.email,
    required this.name,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final containsNameOrEmail = !(password.toLowerCase().contains(name.toLowerCase()) ||
        password.toLowerCase().contains(email.toLowerCase()));
    final minLength = password.length >= 8;
    final hasNumberOrSymbol = RegExp(r'[0-9!@#\$%^&*(),.?":{}|<>]').hasMatch(password);

    Color iconColor(bool condition) => condition ? Colors.blue : Colors.grey;

    return Container(
      width: double.infinity,
      alignment: AlignmentDirectional.center,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.check_circle, color: iconColor(containsNameOrEmail), size: 25),
              const SizedBox(width: 5),
              const Text("Must not contain name or email", style: TextStyle(
                fontSize: 20,
              ),
              ),
            ],
          ),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.check_circle, color: iconColor(minLength), size: 25),
              const SizedBox(width: 5),
              const Text("At least 8 characters", style: TextStyle(
                fontSize: 20,
              ),),
            ],
          ),
          SizedBox(height: 10,),
          Row(mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.check_circle, color: iconColor(hasNumberOrSymbol), size: 25),
              const SizedBox(width: 5),
              const Text("Contains a number or symbol", style: TextStyle(
                fontSize: 20,
              ),),
            ],
          ),
        ],
      ),
    );
  }
}

