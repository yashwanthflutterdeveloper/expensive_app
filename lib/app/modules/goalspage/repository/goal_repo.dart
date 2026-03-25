import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/goals_display_model.dart';

class GoalsDisplayReporitory {
  final DatabaseReference _db = FirebaseDatabase.instance.ref("goals");

  Future<void> addGoal(GoalsDisplayModel goal) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(goal.id).set(goal.toJson());
  }

  Future<List<GoalsDisplayModel>> fetchGoals() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    final snapshot = await _db.child(user.uid).get();
    if (!snapshot.exists) return [];

    final data = snapshot.value as Map<dynamic, dynamic>;
    return data.values
        .map((e) => GoalsDisplayModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> updateGoal(GoalsDisplayModel goal) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(goal.id).update(goal.toJson());
  }
}
