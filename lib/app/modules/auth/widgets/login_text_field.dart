// import 'package:espensive_manager/app/widgets/costom_text_field.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/auth_controller.dart';
//
// final usernameController = TextEditingController();
// final passwordController = TextEditingController();
//
// Widget LoginTextField(AuthController authController) {
//   bool _isview = false;
//   return Column(
//     children: [
//       CustomTextField(
//         label: "Username",
//         hint: "Enter your username",
//         controller: usernameController,
//         prefixIcon: Image.asset('assets/icons/person_login.png', height: 55),
//         width: 420,
//       ),
//       const SizedBox(height: 20),
//       CustomTextField(
//         label: "Password",
//         hint: "Enter your password",
//         controller: passwordController,
//         prefixIcon: Image.asset('assets/icons/password.png', height: 55),
//         isPassword: _isview,
//          suffixIcon: IconButton(onPressed: (){
//            setState((){
//              _isview =!_isview;
//            });
//          }, icon:Icon( _isview ? Icons.visibility : Icons.visibility_off)),
//          width: 420,
//       ),
//     ],
//   );
// }


import 'package:espensive_manager/app/modules/auth/controllers/auth_controller.dart';
import 'package:flutter/material.dart';

import '../../../widgets/costom_text_field.dart';
import 'login_btn.dart';

class LoginTextField extends StatefulWidget {
  final AuthController authController;
  const LoginTextField(this.authController,{Key ? Key}):super(key:Key);

  @override
  State<LoginTextField> createState() => _LoginTextFieldState();
}

class _LoginTextFieldState extends State<LoginTextField> {
  bool _isview = false;


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextField(
          label: "Username",
          hint: "Enter your username",
          controller: usernameController,
          prefixIcon: Image.asset('assets/icons/person_login.png', height: 55),
          width: 420,
        ),
        const SizedBox(height: 20),
        CustomTextField(
          label: "Password",
          hint: "Enter your password",
          controller: passwordController,
          prefixIcon: Image.asset('assets/icons/password.png', height: 55),
          isPassword: _isview,
          suffixIcon: IconButton(onPressed: () {
            setState(() {
              _isview = !_isview;
            });
          }, icon: Icon(_isview ? Icons.visibility : Icons.visibility_off)),
          width: 420,
        ),
      ],
    );
  }
}