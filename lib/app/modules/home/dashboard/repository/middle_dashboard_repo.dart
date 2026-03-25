import 'package:espensive_manager/app/routes/app_routes.dart';

import '../models/middle_dashboard_model.dart';
import 'package:flutter/material.dart';

class MiddleDashboardRepository {
  // Simulated cards (replace route names with your actual GetX routes)
  List<MiddleDashboardCard> getMiddleDashboardCards() {
    return [
      MiddleDashboardCard(
        name: "Saving",
        icon: Icons.add_box_rounded,
        route: AppRoutes.saving,
      ),
      MiddleDashboardCard(
        name: "reminder",
        icon: Icons.circle_notifications_sharp,
        route: AppRoutes.reminder,
      ),
      MiddleDashboardCard(
        name: "Budget",
        icon: Icons.account_balance_wallet_outlined,
        route: AppRoutes.budgetChartsPage,
      ),
    ];
  }
}
