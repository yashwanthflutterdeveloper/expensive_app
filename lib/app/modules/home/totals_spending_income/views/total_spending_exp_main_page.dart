import 'package:espensive_manager/app/modules/home/savings_page/widgets/display_date_month_year.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../controllers/total_spending_exp_mian_controller.dart';
import '../widgets/circle_widget.dart';
import '../widgets/semicircle.dart';
import '../widgets/tapbar.dart';// <- Make sure you import your chart widget

class DashboardDetailPage extends StatelessWidget {
  const DashboardDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments ?? {};
    final controller = Get.put(DashboardDetailController());
    controller.loadData(args);

    final title = (args['title'] ?? 'Overview').toString();
    final RxString selectedDate = DateTime.now().toIso8601String().obs;

    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: WeekCalendarWidget(
                onDateSelected: (date) => selectedDate.value = date,
              ),
            ),

            const SizedBox(height: 20),

            /// ======== Top Circle Overview ========
            Obx(() {
              final lowerTitle = title.toLowerCase();
              double totalAmount = 0;
              bool isIncome = false;
              bool isExpense = false;

              if (lowerTitle == 'income') {
                isIncome = true;
                totalAmount = controller.incomeData.fold(0, (sum, item) => sum + item.amount);
              } else if (lowerTitle == 'expenses') {
                isExpense = true;
                totalAmount = controller.expenseData.fold(0, (sum, item) => sum + item.amount);
              } else if (lowerTitle == 'total') {
                final incomeTotal = controller.incomeData.fold(0.0, (sum, item) => sum + item.amount);
                final expenseTotal = controller.expenseData.fold(0.0, (sum, item) => sum + item.amount);
                final totalBalance = incomeTotal - expenseTotal;
                final totalFlow = incomeTotal + expenseTotal;

              }

              return buildCircleWidget(
                controller,
                isIncome: isIncome,
                isExpense: isExpense,
                totalAmount: totalAmount,
              );
            }),

            const SizedBox(height: 30),

            /// ======== Tabs Section ========
            Container(
              decoration: BoxDecoration(
                color: context.theme.cardColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Obx(() {
                final dateFilter = selectedDate.value.split('T').first;

                return DashboardTabsWidget(
                  tabs: [
                    Tab(text: title),
                    const Tab(text: 'Categories'),
                  ],
                  contentBuilder: (ctx, tabIndex) {
                    /// ======== Transactions Tab ========
                    if (tabIndex == 0) {
                      return _buildTransactionList(controller, title, dateFilter);
                    }

                    /// ======== Category Chart Tab ========
                    else {
                      return _buildCategoryChart(controller, title);
                    }
                  },
                  onTabChanged: (index) {
                    controller.currentTab.value = index;
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  /// ============================================================
  /// Transaction List for Income / Expense / Total
  /// ============================================================
  Widget _buildTransactionList(DashboardDetailController controller, String title, String dateFilter) {
    final lowerTitle = title.toLowerCase();

    if (lowerTitle == 'income') {
      final filtered = controller.incomeData.where((item) => item.date.startsWith(dateFilter)).toList();
      return _buildList(filtered, Colors.green, true);
    } else if (lowerTitle == 'expenses') {
      final filtered = controller.expenseData.where((item) => item.date.startsWith(dateFilter)).toList();
      return _buildList(filtered, Colors.red, false);
    } else {
      final income = controller.incomeData.where((item) => item.date.startsWith(dateFilter)).toList();
      final expense = controller.expenseData.where((item) => item.date.startsWith(dateFilter)).toList();
      final all = [...income, ...expense]..sort((a, b) => b.date.compareTo(a.date));
      return _buildList(all, null, null, controller: controller);
    }
  }

  Widget _buildList(List<dynamic> dataList, Color? color, bool? isIncome,
      {DashboardDetailController? controller}) {
    return ListView.builder(
      itemCount: dataList.length,
      itemBuilder: (context, index) {
        final data = dataList[index];
        final bool isInc = isIncome ?? (controller?.incomeData.contains(data) ?? false);
        final Color itemColor = isInc ? Colors.green : Colors.red;

        return ListTile(
          leading: Icon(
            isInc ? Icons.arrow_downward : Icons.arrow_upward,
            color: itemColor,
          ),
          title: Text(data.title),
          subtitle: Text(
            "${DateTime.parse(data.date).day.toString().padLeft(2, '0')} "
                "${_monthAbbreviation(DateTime.parse(data.date).month)} "
                "${DateTime.parse(data.date).year}",
          ),
          trailing: Text(
            '₹${data.amount.toStringAsFixed(2)}',
            style: TextStyle(color: itemColor, fontWeight: FontWeight.bold),
          ),
        );
      },
    );
  }

  /// ============================================================
  /// Category Chart Section (works for Income, Expense, Total)
  /// ============================================================
  Widget _buildCategoryChart(DashboardDetailController controller, String title) {
    final lowerTitle = title.toLowerCase();

    Map<String, double> dataMap = {};
    double total = 0;

    if (lowerTitle == 'income') {
      total = controller.incomeData.fold(0, (sum, item) => sum + item.amount);
      dataMap = controller.incomeData.fold({}, (map, item) {
        map[item.category] = (map[item.category] ?? 0) + item.amount;
        return map;
      });
    } else if (lowerTitle == 'expenses') {
      total = controller.expenseData.fold(0, (sum, item) => sum + item.amount);
      dataMap = controller.expenseData.fold({}, (map, item) {
        map[item.category] = (map[item.category] ?? 0) + item.amount;
        return map;
      });
    } else {
      for (var item in controller.incomeData) {
        dataMap[item.category] = (dataMap[item.category] ?? 0) + item.amount;
      }
      for (var item in controller.expenseData) {
        dataMap[item.category] = (dataMap[item.category] ?? 0) + item.amount;
      }
      total = dataMap.values.fold(0, (sum, val) => sum + val);
    }

    if (dataMap.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Text('No category data available'),
        ),
      );
    }

    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          /// Category Pie / Gauge Chart
          ///
          const SizedBox(height: 20),
          Container(

              child: CategoryGaugeChart(data: dataMap)),

          const SizedBox(height: 10),

          // /// Category Legend + Percentage
          // ...dataMap.entries.map((entry) {
          //   final percent = total > 0 ? (entry.value / total * 100) : 0.0;
          //   final color = Colors.primaries[
          //   dataMap.keys.toList().indexOf(entry.key) % Colors.primaries.length];
          //   final iconPath = 'assets/icons/${entry.key.toLowerCase()}.svg';
          //
          //   return Padding(
          //     padding: const EdgeInsets.symmetric(vertical: 1.0, horizontal: 20),
          //     child: Row(
          //       children: [
          //         // SVG icon with colored background
          //         // Container(
          //         //   width: 36,
          //         //   height: 36,
          //         //   decoration: BoxDecoration(
          //         //     color: color.withOpacity(0.1),
          //         //     shape: BoxShape.circle,
          //         //   ),
          //         //   child: Center(
          //         //     child: SvgPicture.asset(
          //         //       iconPath,
          //         //       width: 20,
          //         //       height: 20,
          //         //       colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          //         //     ),
          //         //   ),
          //         // ),
          //         const SizedBox(width: 12),
          //         Expanded(
          //           child: Text(
          //             entry.key,
          //             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          //           ),
          //         ),
          //         Text(
          //           '${percent.toStringAsFixed(1)}%',
          //           style: const TextStyle(fontWeight: FontWeight.bold),
          //         ),
          //       ],
          //     ),
          //   );
          // }).toList(),
        ],
      ),
    );
  }
}

/// Helper: month abbreviation
String _monthAbbreviation(int month) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  return months[month - 1];
}
