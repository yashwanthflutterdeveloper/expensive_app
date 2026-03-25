// lib/app/modules/home/dashboard/repository/top_dashboard_repo.dart
import 'package:flutter/material.dart';
import '../models/top_dashboard_model.dart';

class TopDashboardRepository {
  List<DashboardCard> getCards({
    required double totalIncome,
    required double totalExpense,
    required double totalSavings,
  }) {
    return [
      DashboardCard(
        title: "Income",
        amount: "₹${totalIncome.toStringAsFixed(2)}",
        icon: Icons.account_balance_wallet_outlined,
        route: "/totalspendingexppage",
        type: "income",
      ),
      DashboardCard(
        title: "Expenses",
        amount: "₹${totalExpense.toStringAsFixed(2)}",
        icon: Icons.account_balance_wallet_outlined,
        route: "/totalspendingexppage",
        type: "expense",
      ),
      DashboardCard(
        title: "Total",
        amount: "₹${totalSavings.toStringAsFixed(2)}",
        icon: Icons.account_balance_wallet_outlined,
        route: "/totalspendingexppage",
        type: "total",
      ),
    ];
  }
}
