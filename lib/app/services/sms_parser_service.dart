import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:telephony/telephony.dart';
import 'package:espensive_manager/app/modules/home/savings_page/controllers/add_income_saving_controller.dart';
import 'package:espensive_manager/app/modules/home/savings_page/controllers/expense_controller.dart';

// Top-level function for background message handling
@pragma('vm:entry-point')
backgroundMessageHandler(SmsMessage message) async {
  // Ensure Firebase is initialized in the background isolate
  await Firebase.initializeApp();
  await SmsParserService.processSms(message.body ?? "", message.address ?? "");
}

class SmsParserService extends GetxService {
  final Telephony telephony = Telephony.instance;

  static Future<SmsParserService> init() async {
    final service = SmsParserService();
    await service.requestPermissions();
    return service;
  }

  Future<void> requestPermissions() async {
    bool? permissionsGranted = await telephony.requestPhoneAndSmsPermissions;
    if (permissionsGranted == true) {
      _startListening();
    }
  }

  void _startListening() {
    telephony.listenIncomingSms(
      onNewMessage: (SmsMessage message) async {
        // Foreground handler
        await processSms(message.body ?? "", message.address ?? "");
      },
      onBackgroundMessage: backgroundMessageHandler,
    );
  }

  /// Extracts transaction details and saves them securely
  static Future<void> processSms(String body, String sender) async {
    // Basic filter: Check if sender looks like a bank or UPI system (e.g., AD-HDFCBK)
    body = body.toLowerCase();
    
    // Safety check: Ignore regular personal messages
    if (!body.contains("debited") && !body.contains("credited") && !body.contains("spent") && !body.contains("received")) {
      return; 
    }

    double? amount;
    bool isExpense = false;
    String merchant = "Unknown SMS Transaction";

    // 1. Determine Type
    if (body.contains("debited") || body.contains("spent") || body.contains("paid")) {
      isExpense = true;
    } else if (body.contains("credited") || body.contains("received") || body.contains("added")) {
      isExpense = false;
    } else {
      return; // Could not determine type safely
    }

    // 2. Extract Amount
    // Regex matches common formats: Rs. 500, Rs.500.00, INR 500, Rs 500
    RegExp amountRegex = RegExp(r"(?:rs\.?|inr)\s?([0-9,]+(?:\.[0-9]{1,2})?)", caseSensitive: false);
    Match? amountMatch = amountRegex.firstMatch(body);
    if (amountMatch != null && amountMatch.group(1) != null) {
      String amountStr = amountMatch.group(1)!.replaceAll(',', '');
      amount = double.tryParse(amountStr);
    }

    if (amount == null) return; // Cannot parse amount, skip

    // 3. Extract Merchant / Context (very basic approximation based on "to/from [Name]")
    RegExp toRegex = RegExp(r"(?:to|info\s?-\s?|for)\s([^.,]*)", caseSensitive: false);
    Match? toMatch = toRegex.firstMatch(body);
    if (toMatch != null && toMatch.group(1) != null) {
      merchant = "PhonePe/... [Auto]: " + toMatch.group(1)!.trim();
    } else {
      merchant = isExpense ? "Auto-Expense (SMS)" : "Auto-Income (SMS)";
    }

    // Determine category based on sender or text
    String category = "Other";
    if (body.contains('food') || body.contains('zomato') || body.contains('swiggy')) category = "Food";
    else if (body.contains('fuel') || body.contains('petrol')) category = "Fuel";
    else if (body.contains('medical') || body.contains('apollo')) category = "Medical";
    else category = isExpense ? "Auto-Expense" : "Auto-Income";

    // Save directly to Firebase (because we might be in background isolate without access to GetX UI controllers)
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      String collectionPath = isExpense ? 'expenses' : 'incomes';
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection(collectionPath)
          .add({
        'title': merchant,
        'amount': amount,
        'category': category,
        'date': DateTime.now().toIso8601String(),
        'paymentType': 'SMS Parsing',
        'isDeleted': false,
        'timestamp': FieldValue.serverTimestamp(),
      });
      
      // If the app is actively running and controllers are awake, silently reload!
      try {
        if (isExpense && Get.isRegistered<ExpenseController>()) {
          Get.find<ExpenseController>().loadExpenses();
        } else if (!isExpense && Get.isRegistered<IncomeController>()) {
          Get.find<IncomeController>().loadIncomes();
        }
      } catch (e) {
        // We're likely in a background isolate; UI will load fresh next time app opens.
      }
    }
  }
}
