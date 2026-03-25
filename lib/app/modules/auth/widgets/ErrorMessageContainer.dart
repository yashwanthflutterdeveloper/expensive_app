import 'package:flutter/material.dart';

class ErrorMessageContainer extends StatelessWidget {
  final String message;

  const ErrorMessageContainer({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 420, // Align with the width of your text fields
      height: 55, // Align with the height of your text fields
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFD7D7), // Light Red Background
        borderRadius: BorderRadius.circular(20), // Matching your field radius
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 10, // Make it a small, neat indicator
            backgroundColor: Colors.red,
            child: Text(
              '!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Your error message text
          Text(
            message,
            style: const TextStyle(
              color: Color(0xFFC70000),
            ),
          ),
        ],
      ),
    );
  }
}