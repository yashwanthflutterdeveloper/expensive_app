import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/expense_model.dart';

class ExpenseRepository {
  final DatabaseReference _db = FirebaseDatabase.instance.ref("expenses");

  Future<void> addExpense(TransactionModel expense) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(expense.id).set(expense.toJson());
  }

  Future<List<TransactionModel>> fetchExpenses() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    final snapshot = await _db.child(user.uid).get();
    if (!snapshot.exists) return [];

    final data = snapshot.value as Map<dynamic, dynamic>;
    return data.values
        .map((e) => TransactionModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> deleteExpense(String id) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(id).remove();
  }

  Future<void> updateExpense(TransactionModel updatedExpense) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(updatedExpense.id).update(updatedExpense.toJson());
  }
}
