// import 'package:flutter/material.dart';
//
// class PieChartWidget extends StatelessWidget {
//   final Map<String, double> data; // {"Income": 5000, "Expenses": 2000, ...}
//   final Map<String, Color> colors; // {"Income": Colors.green, ...}
//
//   const PieChartWidget({super.key, required this.data, required this.colors});
//
//   @override
//   Widget build(BuildContext context) {
//     double total = data.values.fold(0, (sum, value) => sum + value);
//
//     return SizedBox(
//       width: double.infinity,
//       height: 350,
//       child: Stack(
//         children: [
//           Center(
//             child: CustomPaint(
//               size: const Size(300, 300),
//               painter: _PieChartPainter(data: data, colors: colors, total: total),
//             ),
//           ),
//           Center(
//             child: Text(
//               "₹${total.toStringAsFixed(2)}",
//               style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _PieChartPainter extends CustomPainter {
//   final Map<String, double> data;
//   final Map<String, Color> colors;
//   final double total;
//
//   _PieChartPainter({required this.data, required this.colors, required this.total});
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     double startAngle = -90 * 3.1415926535 / 180; // start from top
//     final Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);
//     final Paint paint = Paint()..style = PaintingStyle.fill;
//
//     data.forEach((key, value) {
//       final sweepAngle = (value / total) * 360 * 3.1415926535 / 180;
//       paint.color = colors[key] ?? Colors.grey;
//       canvas.drawArc(rect, startAngle, sweepAngle, true, paint);
//       startAngle += sweepAngle;
//     });
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/services/settings_service.dart';

class PieChartWidget extends StatelessWidget {
  final Map<String, double> data; // {"Income": 5000, "Expenses": 2000, ...}
  final Map<String, Color> colors; // {"Income": Colors.green, ...}

  const PieChartWidget({super.key, required this.data, required this.colors});

  @override
  Widget build(BuildContext context) {
    // ✅ Calculate only meaningful totals for visualization
    double income = data["Income"] ?? 0;
    double expenses = data["Expenses"] ?? 0;
    double goals = data["Goals"] ?? 0;
    double reminders = data["Reminders"] ?? 0;
    final spendings = expenses.abs() + goals.abs() + reminders.abs();
    final remainingBalance = income.abs() - spendings;
    // ✅ Use absolute values for chart proportions
    double total =
        (income.abs() + expenses.abs() + goals.abs() + reminders.abs());

    return SizedBox(
      width: double.infinity,
      height: 350,
      child: Stack(
        children: [
          Center(
            child: CustomPaint(
              size: const Size(300, 300),
              painter: _PieChartPainter(
                data: data,
                colors: colors,
                total: total,
              ),
            ),
          ),
          // ✅ Display income and expense summary clearly
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Income: ${Get.find<SettingsService>().currencySymbol.value}${income.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "Spent: ${Get.find<SettingsService>().currencySymbol.value}${spendings.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "Balance: ${Get.find<SettingsService>().currencySymbol.value}${remainingBalance.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PieChartPainter extends CustomPainter {
  final Map<String, double> data;
  final Map<String, Color> colors;
  final double total;

  _PieChartPainter({
    required this.data,
    required this.colors,
    required this.total,
  });

  @override
  void paint(Canvas canvas, Size size) {
    double startAngle = -90 * 3.1415926535 / 180; // start from top
    final Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final Paint paint = Paint()..style = PaintingStyle.fill;

    data.forEach((key, value) {
      if (value == 0) return; // skip empty values
      final sweepAngle = (value.abs() / total) * 360 * 3.1415926535 / 180;
      paint.color = colors[key] ?? Colors.grey;
      canvas.drawArc(rect, startAngle, sweepAngle, true, paint);
      startAngle += sweepAngle;
    });
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
