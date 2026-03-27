import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';

class WeekCalendarWidget extends StatefulWidget {
  final ValueChanged<String> onDateSelected; // callback

  const WeekCalendarWidget({super.key, required this.onDateSelected});

  @override
  State<WeekCalendarWidget> createState() => _WeekCalendarWidgetState();
}

class _WeekCalendarWidgetState extends State<WeekCalendarWidget> {
  DateTime selectedDate = DateTime.now();

  List<DateTime> getCurrentWeekDates() {
    final dayOfWeek = selectedDate.weekday;
    final startOfWeek = selectedDate.subtract(Duration(days: dayOfWeek - 1));
    return List.generate(7, (index) => startOfWeek.add(Duration(days: index)));
  }

  void goToNextWeek() {
    setState(() {
      selectedDate = selectedDate.add(const Duration(days: 7));
    });
  }

  void goToPreviousWeek() {
    setState(() {
      selectedDate = selectedDate.subtract(const Duration(days: 7));
    });
  }

  void selectDate(DateTime date) {
    setState(() {
      selectedDate = date;
    });
    final formattedDate = DateFormat('yyyy-MM-dd').format(date);
    widget.onDateSelected(formattedDate); // 🔥 send date to parent
  }

  @override
  Widget build(BuildContext context) {
    final weekDates = getCurrentWeekDates();
    final monthYear = DateFormat.yMMMM().format(selectedDate);

    return Container(
      alignment: Alignment.topCenter,
      width: 400,
      height: 200,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(blurRadius: 30,spreadRadius: 15, color: Get.isDarkMode ? Colors.black26 : Colors.grey.withOpacity(0.5))],
        color: Get.isDarkMode ? Colors.grey[850] : Colors.white,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(onPressed: goToPreviousWeek, icon: const Icon(Icons.arrow_circle_left_outlined)),
              Text(monthYear, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              IconButton(onPressed: goToNextWeek, icon: const Icon(Icons.arrow_circle_right_outlined)),
            ],
          ),
          const SizedBox(height: 10),

          GestureDetector(
            onHorizontalDragEnd: (details) {
              if (details.primaryVelocity! < 0) {
                goToNextWeek();
              } else if (details.primaryVelocity! > 0) {
                goToPreviousWeek();
              }
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: weekDates.map((date) {
                final isSelected = date.day == selectedDate.day &&
                    date.month == selectedDate.month &&
                    date.year == selectedDate.year;

                final isSameMonth = date.month == selectedDate.month;

                return GestureDetector(
                  onTap: () => selectDate(date), // 🔥 call
                  child: Column(
                    children: [
                      Text(
                        DateFormat.E().format(date).substring(0, 2),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isSameMonth ? (Get.isDarkMode ? Colors.white : Colors.black) : Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 10),
                      CircleAvatar(
                        backgroundColor: isSelected ? Colors.blue : Colors.transparent,
                        radius: 18,
                        child: Text(
                          "${date.day}",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            color: isSelected
                                ? Colors.white
                                : (isSameMonth ? (Get.isDarkMode ? Colors.white : Colors.black) : Colors.grey),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
