import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/remainderdisplay_models.dart';

class ReminderDisplayRepository {
  final DatabaseReference _db = FirebaseDatabase.instance.ref("reminders");

  Future<void> addReminder(ReminderDisplayModel reminder) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(reminder.id).set(reminder.toJson());
  }

  Future<void> updateReminder(ReminderDisplayModel reminder) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(reminder.id).update(reminder.toJson());
  }

  Future<void> deleteReminder(String id) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(id).remove();
  }

  Future<List<ReminderDisplayModel>> fetchReminders() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    final snapshot = await _db.child(user.uid).get();
    if (!snapshot.exists) return [];

    final data = snapshot.value as Map<dynamic, dynamic>;
    return data.values
        .map((e) => ReminderDisplayModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
