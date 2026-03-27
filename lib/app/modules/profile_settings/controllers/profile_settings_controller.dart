import 'dart:io';
import 'package:espensive_manager/app/modules/auth/services/auth_service.dart';
import 'package:espensive_manager/app/modules/home/savings_page/controllers/add_income_saving_controller.dart';
import 'package:espensive_manager/app/modules/home/savings_page/controllers/expense_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class ProfileSettingsController extends GetxController {
  final AuthService authService;
  ProfileSettingsController({required this.authService});

  final isLoading = false.obs;
  
  // User Data
  final userEmail = "".obs;
  final userName = "".obs;

  @override
  void onInit() {
    super.onInit();
    _loadUser();
  }

  void _loadUser() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      userEmail.value = user.email ?? "No Email";
      userName.value = user.displayName ?? "User";
    }
  }

  Future<void> updateUsername(String newName) async {
    if (newName.trim().isEmpty) return;
    try {
      isLoading.value = true;
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await user.updateDisplayName(newName);
        await user.reload();
        userName.value = FirebaseAuth.instance.currentUser?.displayName ?? newName;
        
        Get.snackbar("Success", "Username updated successfully!",
            backgroundColor: Colors.green, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to update username",
            backgroundColor: Colors.redAccent, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> changePassword(String currentPassword, String newPassword) async {
    if (newPassword.length < 8) {
      Get.snackbar("Error", "Password must be at least 8 characters",
          backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }
    if (currentPassword.isEmpty) {
      Get.snackbar("Error", "Please enter your current password",
          backgroundColor: Colors.orange, colorText: Colors.white);
      return;
    }
    try {
      isLoading.value = true;
      
      final user = FirebaseAuth.instance.currentUser;
      if (user != null && user.email != null) {
        // Reauthenticate the user first to satisfy Firebase security requirements
        final credential = EmailAuthProvider.credential(email: user.email!, password: currentPassword);
        await user.reauthenticateWithCredential(credential);
      }

      bool success = await authService.updatePassword(newPassword);
      if (success) {
        Get.snackbar("Success", "Password changed successfully!",
            backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        Get.snackbar("Error", "Failed to change password.",
            backgroundColor: Colors.redAccent, colorText: Colors.white);
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Authentication failed. Check your current password.",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
    } catch (e) {
      Get.snackbar("Error", "Failed to change password: ${e.toString()}",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await authService.logout();
    Get.offAllNamed('/login'); // Assuming '/login' is the route name for AppRoutes.login
  }

  Future<void> deleteAccount() async {
    try {
      isLoading.value = true;
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await user.delete();
        await authService.logout();
        Get.offAllNamed('/login');
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        Get.snackbar("Security Error", "Please log out and log back in before deleting your account.", 
          backgroundColor: Colors.orange, colorText: Colors.white, duration: const Duration(seconds: 4));
      } else {
        Get.snackbar("Error", e.message ?? "Failed to delete account.", backgroundColor: Colors.redAccent, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to delete account.", backgroundColor: Colors.redAccent, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> exportDataToCSV() async {
    try {
      List<String> csvRows = ["Type,Title,Category,Amount,Date,PaymentType"];
      
      if (Get.isRegistered<IncomeController>()) {
        final incomes = Get.find<IncomeController>().incomes;
        for (var i in incomes) {
          csvRows.add("Income,${i.title},${i.category},${i.amount},${i.date},${i.paymentType}");
        }
      }
      
      if (Get.isRegistered<ExpenseController>()) {
        final expenses = Get.find<ExpenseController>().expenses;
        for (var e in expenses) {
          csvRows.add("Expense,${e.title},${e.category},${e.amount},${e.date},${e.paymentType}");
        }
      }
      
      String csv = csvRows.join('\n');
      final directory = Directory('/storage/emulated/0/Download');
      
      if (await directory.exists()) {
        String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
        final file = File('${directory.path}/expensive_manager_export_$timestamp.csv');
        await file.writeAsString(csv);
        Get.snackbar("Success", "CSV exported to Downloads folder!", backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        Get.snackbar("Error", "Could not find Downloads folder.", backgroundColor: Colors.redAccent, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to export CSV: $e", backgroundColor: Colors.redAccent, colorText: Colors.white);
    }
  }

  Future<void> exportDataToPDF() async {
    try {
      final pdf = pw.Document();

      List<List<String>> tableData = [
        ["Type", "Title", "Category", "Amount", "Date", "PaymentType"]
      ];

      if (Get.isRegistered<IncomeController>()) {
        final incomes = Get.find<IncomeController>().incomes;
        for (var i in incomes) {
          tableData.add(["Income", i.title, i.category, i.amount.toStringAsFixed(2), i.date.split("T").first, i.paymentType]);
        }
      }

      if (Get.isRegistered<ExpenseController>()) {
        final expenses = Get.find<ExpenseController>().expenses;
        for (var e in expenses) {
          tableData.add(["Expense", e.title, e.category, e.amount.toStringAsFixed(2), e.date.split("T").first, e.paymentType]);
        }
      }

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text("Expensive Manager - Transaction Report", style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 20),
                pw.TableHelper.fromTextArray(context: context, data: tableData),
              ],
            );
          },
        ),
      );

      final directory = Directory('/storage/emulated/0/Download');

      if (await directory.exists()) {
        String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
        final file = File('${directory.path}/expensive_manager_export_$timestamp.pdf');
        await file.writeAsBytes(await pdf.save());
        Get.snackbar("Success", "PDF exported to Downloads folder!", backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        Get.snackbar("Error", "Could not find Downloads folder for PDF.", backgroundColor: Colors.redAccent, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to export PDF: $e", backgroundColor: Colors.redAccent, colorText: Colors.white);
    }
  }
}
