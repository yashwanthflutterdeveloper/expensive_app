import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../widgets/costom_text_field.dart';
import '../controllers/reminderpage_controller.dart';
import '../../reminderdisplay/controllers/reminderdiplay_controller.dart';

class AddReminderPage extends StatefulWidget {
  const AddReminderPage({super.key});

  @override
  State<AddReminderPage> createState() => _AddReminderPageState();
}

class _AddReminderPageState extends State<AddReminderPage> {
  final ReminderController controller = Get.find<ReminderController>();

  final titleController = TextEditingController();
  final amountController = TextEditingController();
  String frequency = "Monthly";
  String selectedDate = DateFormat('dd-MMM-yyyy').format(DateTime.now());

  Future<void> _pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      setState(() {
        selectedDate = DateFormat('dd-MMM-yyyy').format(pickedDate);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Set Reminders")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
        
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.topLeft,
                child: Text("reminder for",
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 20,),
              CustomTextField(
                label: "Select Bill",
                hint: "Enter bill name",
                controller: titleController,
                prefixIcon: Icon(Icons.receipt_long),
              ),
        
        
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.topLeft,
                child: Text("Amount",
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 20,),
              CustomTextField(
                label: "Amount",
                hint: "Enter amount",
                controller: amountController,
                prefixIcon: Icon(Icons.currency_rupee),
              ),
        
        
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.topLeft,
                child: Text("Contribution Type",
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 20,),
              DropdownButtonFormField<String>(
                value: frequency,
                items: ["Daily","Weekly","Monthly", "Yearly"]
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
                child: Text("Deadline",
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 20,),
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
                onPressed: () async {
                  if (titleController.text.isNotEmpty &&
                      amountController.text.isNotEmpty) {
                    await controller.addReminder( // Add 'await'
                      titleController.text,
                      double.parse(amountController.text),
                      frequency,
                      selectedDate,
                    );
                    if (Get.isRegistered<ReminderDashboardController>()) {
                      Get.find<ReminderDashboardController>().loadReminders();
                    }
                    Get.back(); // Go back after saving
                  }
                },
                child: const Text("Set Reminder"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  fixedSize: Size(400, 50),
                  foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10))
                    )
        
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
