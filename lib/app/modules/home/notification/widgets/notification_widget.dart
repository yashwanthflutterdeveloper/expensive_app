import 'package:espensive_manager/app/modules/home/transactions/views/transactionlistwidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/notification_controller.dart';
import '../models/notification_model.dart';

class NotificationListWidget extends StatelessWidget {
  final NotificationController controller = Get.find();

  NotificationListWidget({super.key});

  Color _getColor(String process) {
    switch (process.toLowerCase()) {
      case "income":
        return Colors.green;
      case "expense":
        return Colors.red;
      default:
        return Colors.blue; // other
    }
  }

  IconData _getIcon(String process) {
    switch (process.toLowerCase()) {
      case "income":
        return Icons.arrow_downward; // incoming money
      case "expense":
        return Icons.arrow_upward; // outgoing money
      default:
        return Icons.info; // other
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final data = controller.last24Hours;

      if (data.isEmpty) {
        return SingleChildScrollView(child: TransactionListWidget());
      }

      data.sort((a, b) => b.dateTime.compareTo(a.dateTime));

      return ListView.builder(
        shrinkWrap: true,
        itemCount: data.length,
        itemBuilder: (context, index) {
          final tx = data[index];
          final formattedDate = DateFormat('dd-MM-yyyy').format(tx.dateTime);
          final formattedTime = DateFormat('h:mm a').format(tx.dateTime);

          final color = _getColor(tx.process);
          final icon = _getIcon(tx.process);

          return ListTile(
            leading: CircleAvatar(
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, color: color, size: 24),
            ),
            title: Text(
              tx.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${tx.category} • ${tx.process}"),
                Text("$formattedDate • $formattedTime"),
              ],
            ),
            trailing: Text(
              "₹${tx.amount.toStringAsFixed(2)}",
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        },
      );
    });
  }
}
