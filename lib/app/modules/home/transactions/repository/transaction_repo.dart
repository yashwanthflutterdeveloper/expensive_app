import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import '../../savings_page/models/expense_model.dart';
import '../models/transaction_model.dart';

class TransactionRepository {
  final DatabaseReference _db = FirebaseDatabase.instance.ref("transactions");

  Future<void> addTransaction(TransactionModel transaction) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(transaction.id).set(transaction.toJson());
  }

  Future<List<TransactionModel>> fetchTransactions() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    final snapshot = await _db.child(user.uid).get();
    if (!snapshot.exists) return [];

    final data = snapshot.value as Map<dynamic, dynamic>;
    return data.values
        .map((e) => TransactionModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> deleteTransaction(String id) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(id).remove();
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(transaction.id).update(transaction.toJson());
  }

}
