import 'package:espensive_manager/app/modules/auth/controllers/auth_controller.dart';
import 'package:espensive_manager/app/modules/auth/repository/auth_repo.dart';
import 'package:espensive_manager/app/modules/auth/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

const Color _defaultBorderFillColor = Color(0xFFF5F6F7);
const Color _defaultBorderColor = Color(0xFFDCDFE3);
const Color _glowColor = Color.fromARGB(255, 33, 150, 243); // blue focus glow
const Color _glowColorError = Color.fromARGB(208, 253, 71, 71); // red glow

class CustomTextField extends StatefulWidget {
  final String? label;
  final String hint;
  final TextEditingController controller;
  final Widget? prefixIcon;
  final bool isPassword;
  final double? height;
  final double? width;
  final Widget? suffixIcon;

  const CustomTextField({
    super.key,
    this.label,
    required this.hint,
    required this.controller,
    this.prefixIcon,
    this.isPassword = false,
    this.height,
    this.width,
    this.suffixIcon
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  final FocusNode _focusNode = FocusNode();
  bool _obscureText = true;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (_isFocused != _focusNode.hasFocus) {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.put(AuthController(service: AuthService(repo: AuthRepo())));

    Widget? prefix;
 if (widget.prefixIcon is Widget) {
      prefix = Padding(
        padding: const EdgeInsets.all(10.0),
        child: widget.prefixIcon,
      );
    }

    return Obx(() {
      final state = authController.fieldState.value;
      final Color activeBorderColor = state == TextFieldState.error
          ? _glowColorError
          : state == TextFieldState.success
          ? Colors.green
          : _isFocused
          ? _glowColor
          : _defaultBorderColor;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 55,
        width: widget.width ?? double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Get.isDarkMode ? Colors.grey[850] : _defaultBorderFillColor,
          boxShadow: _isFocused || state != TextFieldState.normal
              ? [
            BoxShadow(
              color: activeBorderColor.withOpacity(Get.isDarkMode ? 0.8 : 0.45),
              blurRadius: 2,
              spreadRadius: 2,
            ),
          ]
              : [],
        ),
        child: TextFormField(
          controller: widget.controller,
          focusNode: _focusNode,
          obscureText: widget.isPassword ? _obscureText : false,
          decoration: InputDecoration(
            hintText: widget.hint,
            prefixIcon: prefix,
            suffixIcon: widget.suffixIcon,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: activeBorderColor, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: activeBorderColor, width: 1),
            ),
          ),
        ),
      );
    });
  }
}
