import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import '../models/reminderpage_models.dart';

class ReminderRepository {
  final DatabaseReference _db = FirebaseDatabase.instance.ref("reminders");

  Future<void> addReminder(ReminderModel reminder) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(reminder.id).set(reminder.toJson());
  }

  Future<List<ReminderModel>> fetchReminders() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    final snapshot = await _db.child(user.uid).get();
    if (!snapshot.exists) return [];

    final data = snapshot.value as Map<dynamic, dynamic>;
    return data.values
        .map((e) => ReminderModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
