import 'package:get/get.dart';
import '../../savings_page/models/expense_model.dart';
import '../models/transaction_model.dart';
import '../repository/transaction_repo.dart';

class TransactionService {
  final TransactionRepository _repo = TransactionRepository();

  Future<void> add(TransactionModel transaction) => _repo.addTransaction(transaction);

  Future<List<TransactionModel>> fetchAll() => _repo.fetchTransactions();

  Future<void> delete(String id) => _repo.deleteTransaction(id);
}
