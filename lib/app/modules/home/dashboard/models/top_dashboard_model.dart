// lib/app/modules/home/dashboard/models/top_dashboard_model.dart
import 'package:flutter/material.dart';

class DashboardCard {
  final String title;
  final String amount;
  final IconData icon;
  final String route;
  final String type; // income, expense, total

  DashboardCard({
    required this.title,
    required this.amount,
    required this.icon,
    required this.route,
    required this.type,
  });
}
