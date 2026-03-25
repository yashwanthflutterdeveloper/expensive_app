// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../../widgets/costom_button.dart';
// import '../../../../widgets/costom_text_field.dart';
// import '../controllers/add_income_saving_controller.dart';
// import '../controllers/category_controller.dart';
// import 'display_date_month_year.dart';
//
// class AddIncomeSavingPage extends StatelessWidget {
//   AddIncomeSavingPage({super.key});
//
//   final _titleController = TextEditingController();
//   final _amountController = TextEditingController();
//   final IncomeController controller = Get.find();
//   final CategoryController categoryController = Get.put(CategoryController());
//
//   final RxString selectedDate = DateTime.now().toString().obs;
//   final RxString selectedPaymentType = "Offline".obs; // NEW DROPDOWN STATE
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Add Income")),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             /// ✅ Calendar widget
//             WeekCalendarWidget(
//               onDateSelected: (date) => selectedDate.value = date,
//             ),
//
//             const SizedBox(height: 20),
//             Align(
//               alignment: Alignment.topLeft,
//               child: Text("Income Title",
//                 style: TextStyle(
//                   color: Colors.grey,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//             ),
//             SizedBox(height: 10,),
//             CustomTextField(
//               label: "Income Title",
//               hint: "Enter source type",
//               controller: _titleController,
//               prefixIcon: Icons.title,
//               height: 55,
//               width: double.infinity,
//             ),
//
//             const SizedBox(height: 20),
//             Align(
//               alignment: Alignment.topLeft,
//               child: Text("Amount",
//                 style: TextStyle(
//                   color: Colors.grey,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//             ),
//             SizedBox(height: 10,),
//             CustomTextField(
//               label: "Amount",
//               hint: "Enter Amount",
//               controller: _amountController,
//               prefixIcon: Icons.currency_rupee,
//               height:55,
//               width: double.infinity,
//             ),
//
//             /// ✅ NEW: Payment Type Dropdown
//             Align(
//               alignment: Alignment.topLeft,
//               child: Text(
//                 "Payment Type",
//                 style: TextStyle(
//                     color: Colors.grey,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 20),
//               ),
//             ),
//             const SizedBox(height: 10),
//             Obx(() {
//               return DropdownButtonFormField<String>(
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   contentPadding:
//                   const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//                 ),
//                 value: selectedPaymentType.value,
//                 items: ["Online", "Offline"]
//                     .map((type) => DropdownMenuItem(
//                   value: type,
//                   child: Text(type),
//                 ))
//                     .toList(),
//                 onChanged: (value) {
//                   if (value != null) selectedPaymentType.value = value;
//                 },
//               );
//             }),
//
//             const SizedBox(height: 10),
//
//             const SizedBox(height: 30),
//             Align(
//               alignment: Alignment.topLeft,
//               child: Text("Income Category",
//                 style: TextStyle(
//                   color: Colors.grey,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//             ),
//             SizedBox(height: 20,),
//             /// ✅ Categories with Add Button
//             Obx(() {
//               return Wrap(
//                 spacing: 12,
//                 children: [
//                   ...categoryController.categories.map((cat) {
//                     return ChoiceChip(
//                       backgroundColor: Colors.white,
//                       selectedColor: Colors.blue,
//                       shadowColor: Colors.blue,
//                       label: Text(cat),
//                       selected: categoryController.selectedCategory.value == cat,
//                       onSelected: (_) => categoryController.selectCategory(cat),
//                     );
//                   }).toList(),
//
//                   /// 🔹 Add New Category Button
//                   ActionChip(
//                     avatar: const Icon(Icons.add, size: 18),
//                     label: const Text("Add"),
//                     onPressed: () {
//                       Get.dialog(
//                         AlertDialog(
//                           title: const Text("Add Category"),
//                           content: TextField(
//                             autofocus: true,
//                             onSubmitted: (value) {
//                               categoryController.addCategory(value);
//                               Get.back();
//                             },
//                             decoration: const InputDecoration(
//                               hintText: "Enter category name",
//                             ),
//                           ),
//                           actions: [
//                             TextButton(
//                               onPressed: () => Get.back(),
//                               child: const Text("Cancel"),
//                             )
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ],
//               );
//             }),
//
//             const SizedBox(height: 50),
//
//             /// ✅ Save Button
//             Obx(() {
//               return CustomButton(
//                 text: controller.isLoading.value ? "Saving..." : "ADD INCOME",
//                 height: 60,
//                 width: double.infinity,
//                 textSize: 25,
//                 onPressed: () async {
//                   await controller.addIncome(
//                     _titleController.text.trim(),
//                     double.tryParse(_amountController.text.trim()) ?? 0,
//                     categoryController.selectedCategory.value.isEmpty
//                         ? "Other"
//                         : categoryController.selectedCategory.value,
//                     selectedDate.value,
//                       selectedPaymentType.value,
//
//                   );
//                   Get.back();
//
//
//                 },
//               );
//             }),
//             SizedBox(height: 20,)
//           ],
//         ),
//       ),
//     );
//   }
// }
