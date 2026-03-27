import 'package:espensive_manager/app/modules/home/dashboard/widgets/bottom_dashboard.dart';
import 'package:espensive_manager/app/modules/home/dashboard/widgets/middle_dashboard.dart';
import 'package:espensive_manager/app/modules/home/dashboard/widgets/top_dashboard.dart';
import 'package:flutter/material.dart';
import '../../savings_page/widgets/expenselist_widget.dart';
import '../../savings_page/widgets/incomelist_widget.dart';
import '../../transactions/views/transactionlistwidget.dart';
import 'package:get/get.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          // Top dashboard (Income, Expense, Total)
          TopDashboard(),

          // Middle dashboard + Transactions + Income/Expense lists
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: context.theme.cardColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Get.isDarkMode ? Colors.black.withOpacity(0.5) : Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 10,
                  ),
                ],
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MiddleDashboardView(),
                    const SizedBox(height: 20),

                    // Transactions list
                     TransactionListWidget(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
