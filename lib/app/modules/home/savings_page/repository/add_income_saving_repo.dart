import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/expense_model.dart';

class IncomeRepository {
  final DatabaseReference _db = FirebaseDatabase.instance.ref("incomes");

  Future<void> addIncome(TransactionModel income) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(income.id).set(income.toJson());
  }

  Future<List<TransactionModel>> fetchIncomes() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    final snapshot = await _db.child(user.uid).get();
    if (!snapshot.exists) return [];

    final data = snapshot.value as Map<dynamic, dynamic>;
    return data.values
        .map((e) => TransactionModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> deleteIncome(String id) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(id).remove();
  }

  Future<void> updateIncome(TransactionModel updatedIncome) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    // ✅ Use updatedIncome, not undefined variable
    await _db.child(user.uid).child(updatedIncome.id).update(updatedIncome.toJson());
  }
}
