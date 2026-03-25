import 'package:flutter/material.dart';

class SummaryCardWidget extends StatelessWidget {
  final String label;
  final double amount;
  final Color color;

  const SummaryCardWidget({super.key, required this.label, required this.amount, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.black87)),
          Text("₹${amount.toStringAsFixed(2)}",
              style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
        ],
      ),
    );
  }
}
