import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../models/reminderpage_models.dart';
import '../repository/reminderpage_repo.dart';

class ReminderController extends GetxController {
  final ReminderRepository _repo = ReminderRepository();
  var reminders = <ReminderModel>[].obs;

  Future<void> loadReminders() async {
    reminders.value = await _repo.fetchReminders();
  }

  Future<void> addReminder(String title, double amount, String frequency, String date) async {
    final reminder = ReminderModel(
      id: const Uuid().v4(),
      title: title,
      amount: amount,
      frequency: frequency,
      date: date,
    );
    reminders.add(reminder);
    reminders.refresh();
    await _repo.addReminder(reminder);
  }
}
