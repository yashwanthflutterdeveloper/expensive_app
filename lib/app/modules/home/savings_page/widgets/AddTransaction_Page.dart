import 'package:espensive_manager/app/modules/home/savings_page/widgets/saving_display.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../widgets/costom_button.dart';
import '../../../../widgets/costom_text_field.dart';
import '../controllers/category_controller.dart';
import '../controllers/add_income_saving_controller.dart';
import '../controllers/expense_controller.dart';
import 'display_date_month_year.dart';

class AddTransactionPage extends StatefulWidget {
  final TransactionType type;

  const AddTransactionPage({super.key, required this.type});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  final CategoryController categoryController = Get.put(CategoryController());

  final RxString selectedDate = DateTime.now().toString().obs;
  final RxString selectedPaymentType = "Offline".obs;
  String? transactionId; // For update case
  bool isEditMode = false;

  @override
  void initState() {
    super.initState();

    // ✅ Read arguments passed from edit page
    final args = Get.arguments;
    if (args != null && args.isNotEmpty) {
      isEditMode = true;
      transactionId = args["id"];
      _titleController.text = args["title"] ?? '';
      _amountController.text = args["amount"]?.toString() ?? '';
      categoryController.selectedCategory.value = args["category"] ?? '';
      selectedDate.value = args["date"] ?? DateTime.now().toString();
      selectedPaymentType.value = args["paymentType"] ?? "Offline";
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isIncome = widget.type == TransactionType.income;
    final controller = isIncome ? Get.find<IncomeController>() : Get.find<ExpenseController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode
            ? (isIncome ? "Edit Income" : "Edit Expense")
            : (isIncome ? "Add Income" : "Add Expense")),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            WeekCalendarWidget(onDateSelected: (date) => selectedDate.value = date),

            const SizedBox(height: 15),
            _buildLabel(isIncome ? "Income Title" : "Expense Title"),
            CustomTextField(
              label: isIncome ? "Income Title" : "Expense Title",
              hint: "Enter ${isIncome ? 'source' : 'expense'} type",
              controller: _titleController,
              prefixIcon: const Icon(Icons.title),
              height: 55,
              width: double.infinity,
            ),

            const SizedBox(height: 15),
            _buildLabel("Amount"),
            CustomTextField(
              label: "Amount",
              hint: "Enter Amount",
              controller: _amountController,
              suffixIcon: const Icon(Icons.currency_rupee),
              height: 55,
              width: double.infinity,
            ),

            const SizedBox(height: 15),
            _buildLabel("Payment Type"),
            Obx(() {
              return DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                ),
                value: selectedPaymentType.value,
                items: ["Online", "Offline"]
                    .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) selectedPaymentType.value = value;
                },
              );
            }),

            const SizedBox(height: 20),
            _buildLabel(isIncome ? "Income Category" : "Expense Category"),
            Obx(() {
              return Wrap(
                spacing: 12,
                children: [
                  ...categoryController.categories.map((cat) {
                    return ChoiceChip(
                      backgroundColor: Colors.white,
                      selectedColor: Colors.blue,
                      label: Text(cat),
                      selected: categoryController.selectedCategory.value == cat,
                      onSelected: (_) => categoryController.selectCategory(cat),
                    );
                  }).toList(),
                  ActionChip(
                    avatar: const Icon(Icons.add, size: 18),
                    label: const Text("Add"),
                    onPressed: () {
                      Get.dialog(
                        AlertDialog(
                          title: const Text("Add Category"),
                          content: TextField(
                            autofocus: true,
                            onSubmitted: (value) {
                              categoryController.addCategory(value);
                              Get.back();
                            },
                            decoration: const InputDecoration(hintText: "Enter category name"),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Get.back(),
                              child: const Text("Cancel"),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ],
              );
            }),

            const SizedBox(height: 40),
            Obx(() {
              final isLoading = isIncome
                  ? (controller as IncomeController).isLoading.value
                  : (controller as ExpenseController).isLoading.value;

              return CustomButton(
                text: isLoading
                    ? "Saving..."
                    : isEditMode
                    ? "UPDATE"
                    : (isIncome ? "ADD INCOME" : "ADD EXPENSE"),
                height: 55,
                width: double.maxFinite,
                textSize: 22,
                onPressed: () async {
                  final title = _titleController.text.trim();
                  final amount = double.tryParse(_amountController.text.trim()) ?? 0;
                  final category = categoryController.selectedCategory.value.isEmpty
                      ? "Other"
                      : categoryController.selectedCategory.value;

                  if (isEditMode) {
                    // ✅ Update existing record
                    if (isIncome) {
                      await (controller as IncomeController).updateIncome(
                        transactionId!,
                        title,
                        amount,
                        category,
                        selectedDate.value,
                        selectedPaymentType.value,
                      );
                    } else {
                      await (controller as ExpenseController).updateExpense(
                        transactionId!,
                        title,
                        amount,
                        category,
                        selectedDate.value,
                        selectedPaymentType.value,
                      );
                    }

                    Get.snackbar("Updated", "Transaction updated successfully",
                        snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.green);
                  } else {
                    // ✅ Add new record
                    if (isIncome) {
                      await (controller as IncomeController).addIncome(
                        title,
                        amount,
                        category,
                        selectedDate.value,
                        selectedPaymentType.value,
                        _titleController,
                        _amountController,
                      );
                    } else {
                      await (controller as ExpenseController).addExpense(
                        title,
                        amount,
                        category,
                        selectedDate.value,
                        selectedPaymentType.value,
                        _titleController,
                        _amountController,
                      );
                    }
                  }

                  Get.offAllNamed('/bottomnav'); // Return to home screen after saving/updating
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) => Align(
    alignment: Alignment.topLeft,
    child: Text(
      text,
      style: const TextStyle(
        color: Colors.grey,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
    ),
  );
}
