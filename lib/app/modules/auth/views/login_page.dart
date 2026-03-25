import 'package:espensive_manager/app/modules/auth/widgets/login_btn.dart';
import 'package:espensive_manager/app/modules/auth/widgets/login_text_field.dart';
import 'package:espensive_manager/app/modules/auth/widgets/login_widgets.dart';
import 'package:espensive_manager/app/widgets/logo_two_lines.dart';
import 'package:flutter/material.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: LoginWidget()
      )
    );
  }
}
