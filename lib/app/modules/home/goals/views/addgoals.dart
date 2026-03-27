import 'dart:ui'; // For ImageFilter
import 'package:espensive_manager/app/modules/goalspage/views/goals_dispaly_page.dart';
import 'package:espensive_manager/app/modules/goalspage/controllers/goals_display_controller.dart';
import 'package:espensive_manager/app/routes/app_routes.dart';
import 'package:espensive_manager/app/widgets/costom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/addgoals_controller.dart';

class AddGoalPage extends StatefulWidget {
  const AddGoalPage({super.key});

  @override
  State<AddGoalPage> createState() => _AddGoalPageState();
}

class _AddGoalPageState extends State<AddGoalPage> {
  final GoalController controller = Get.isRegistered<GoalController>() ? Get.find<GoalController>() : Get.put(GoalController());

  final titleController = TextEditingController();
  final amountController = TextEditingController();
  String contributionType = "Monthly";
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
      appBar: AppBar(title: const Text("Add Goal")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Goal Title",
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              CustomTextField(
                label: "Goal Title",
                hint: "Enter goal title",
                controller: titleController,
                prefixIcon: Icon(Icons.flag),
              ),

              const SizedBox(height: 12),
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
              const SizedBox(height: 10),
              CustomTextField(
                label: "Amount",
                hint: "Enter goal amount",
                controller: amountController,
                suffixIcon: Icon(Icons.currency_rupee),
              ),

              const SizedBox(height: 12),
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
              const SizedBox(height: 10),
              // Contribution Type Dropdown with blur and custom size
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: context.theme.cardColor.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Get.isDarkMode ? Colors.white24 : Colors.grey.withOpacity(0.3)),
                    ),
                    child: DropdownButtonFormField<String>(
                      borderRadius: BorderRadius.circular(20),
                      value: contributionType,
                      items: ["Daily", "Weekly", "Monthly", "Yearly"]
                          .map((type) => DropdownMenuItem(
                        value: type,
                        child: Text(
                          type,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ))
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          contributionType = value!;
                        });
                      },
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        labelText: "Contribution Type",
                        labelStyle: TextStyle(fontSize: 14, color: Get.isDarkMode ? Colors.white70 : Colors.black87),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),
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
              const SizedBox(height: 10),
              InkWell(
                onTap: _pickDate,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: "Date",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(selectedDate),
                ),
              ),

              const SizedBox(height: 100),

              ElevatedButton(
                onPressed: () {
                  if (titleController.text.isNotEmpty &&
                      amountController.text.isNotEmpty) {
                    controller.addGoal(
                      titleController.text,
                      double.parse(amountController.text),
                      contributionType,
                      selectedDate,
                    );
                    if (Get.isRegistered<GoalsDisplayController>()) {
                       Get.find<GoalsDisplayController>().loadGoals();
                    }
                   Navigator.push(context, MaterialPageRoute(builder: (context) =>GoalsPage()));
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  fixedSize: const Size(400, 50),
                  foregroundColor: Colors.white,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
                child: const Text(
                  "Save Goal",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
