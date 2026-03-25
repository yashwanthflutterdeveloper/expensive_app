import 'package:flutter/material.dart';

typedef TabContentBuilder = Widget Function(BuildContext context, int selectedIndex);

class DashboardTabsWidget extends StatelessWidget {
  final List<Tab> tabs;
  final TabContentBuilder contentBuilder;
  final int initialIndex;

  const DashboardTabsWidget({
    super.key,
    required this.tabs,
    required this.contentBuilder,
    this.initialIndex = 0, required Null Function(dynamic index) onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: DefaultTabController(
        initialIndex: initialIndex,
        length: tabs.length,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: TabBar(
                indicator: UnderlineTabIndicator(
                  borderSide: BorderSide(width: 3.5, color: Theme.of(context).primaryColor),
                  insets: const EdgeInsets.symmetric(horizontal: 24),
                ),
                labelColor: Theme.of(context).primaryColor,
                unselectedLabelColor: Colors.grey,
                tabs: tabs,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              // change height as required
              height: 420,
              child: TabBarView(
                children: List.generate(
                  tabs.length,
                      (index) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: contentBuilder(context, index),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
