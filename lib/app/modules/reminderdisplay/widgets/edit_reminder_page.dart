import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../widgets/costom_text_field.dart';
import '../controllers/reminderdiplay_controller.dart';
import '../models/remainderdisplay_models.dart';

class EditReminderPage extends StatefulWidget {
  final ReminderDisplayModel reminder;
  const EditReminderPage({super.key, required this.reminder});

  @override
  State<EditReminderPage> createState() => _EditReminderPageState();
}

class _EditReminderPageState extends State<EditReminderPage> {
  final ReminderDashboardController controller =
  Get.find<ReminderDashboardController>();

  late TextEditingController titleController;
  late TextEditingController amountController;
  late String frequency;
  late String selectedDate;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.reminder.title);
    amountController =
        TextEditingController(text: widget.reminder.amount.toString());
    frequency = widget.reminder.frequency;
    selectedDate = widget.reminder.date;
  }

  Future<void> _pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateFormat('dd-MM-yyyy').parse(widget.reminder.date),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      setState(() {
        selectedDate = DateFormat('dd-MM-yyyy').format(pickedDate);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Reminder")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Reminder for",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: "Select Bill",
              hint: "Enter bill name",
              controller: titleController,
              prefixIcon: Icon(Icons.receipt_long),
            ),

            const SizedBox(height: 20),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Amount",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: "Amount",
              hint: "Enter amount",
              controller: amountController,
              prefixIcon: Icon(Icons.currency_rupee),
            ),

            const SizedBox(height: 20),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Contribution Type",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: frequency,
              items: ["Daily", "Weekly", "Monthly", "Yearly"]
                  .map((type) => DropdownMenuItem(
                value: type,
                child: Text(type),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  frequency = value!;
                });
              },
              decoration: InputDecoration(
                labelText: "Frequency",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),

            const SizedBox(height: 20),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                "Deadline",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            const SizedBox(height: 20),
            InkWell(
              onTap: _pickDate,
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: "Date",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(selectedDate),
              ),
            ),

            const SizedBox(height: 100),
            ElevatedButton(
              onPressed: () {
                final updatedReminder = ReminderDisplayModel(
                  id: widget.reminder.id,
                  title: titleController.text,
                  amount: double.parse(amountController.text),
                  frequency: frequency,
                  date: selectedDate,
                );
                controller.updateReminder(updatedReminder);
                Get.back();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                fixedSize: const Size(400, 50),
                foregroundColor: Colors.white,
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10))),
              ),
              child: const Text("Update Reminder"),
            ),
          ],
        ),
      ),
    );
  }
}
