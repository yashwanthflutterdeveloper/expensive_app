import 'package:flutter/gestures.dart';
import 'package:espensive_manager/app/widgets/costom_text_field.dart';
import 'package:espensive_manager/app/widgets/logo_two_lines.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/register_controller.dart';
import '../widgets/ErrorMessageContainer.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final RegisterController registerController = Get.find<RegisterController>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sign Up"),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              logoTwoLines(),
              const SizedBox(height: 40),

              // Error Message Section
              Obx(() {
                if (registerController.registerErrorMessage.value != null) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: ErrorMessageContainer(
                      message: registerController.registerErrorMessage.value!,
                    ),
                  );
                }
                return const SizedBox.shrink();
              }),

              // Email Field
              CustomTextField(
                label: "Email",
                hint: "Enter your email",
                controller: _emailController,
                prefixIcon: const Icon(Icons.email_outlined),
              ),
              const SizedBox(height: 20),

              // Password Field
              CustomTextField(
                label: "Password",
                hint: "Create a password",
                controller: _passwordController,
                prefixIcon: const Icon(Icons.lock_outline),
                isPassword: true,
              ),
              const SizedBox(height: 20),

              // Confirm Password Field
              CustomTextField(
                label: "Confirm Password",
                hint: "Re-enter your password",
                controller: _confirmPasswordController,
                prefixIcon: const Icon(Icons.lock_outline),
                isPassword: true,
              ),
              const SizedBox(height: 40),

              // Register Button
              Obx(() {
                return ElevatedButton(
                  onPressed: registerController.isLoading.value
                      ? null
                      : () {
                          registerController.register(
                            _emailController.text,
                            _passwordController.text,
                            _confirmPasswordController.text,
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    fixedSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: registerController.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          "Sign Up",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                );
              }),
              const SizedBox(height: 30),

              // Login Navigation
              RichText(
                text: TextSpan(
                  text: "Already have an account? ",
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                  children: [
                    TextSpan(
                      text: "Login",
                      style: const TextStyle(
                        color: Colors.blue,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = () => Get.back(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
