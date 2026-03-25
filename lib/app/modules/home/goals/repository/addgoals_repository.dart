import 'package:espensive_manager/app/modules/home/goals/models/addgoals_models.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';


class GoalRepository {
  final DatabaseReference _db = FirebaseDatabase.instance.ref("goals");

  Future<void> addGoal(GoalModel goal) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(goal.id).set(goal.toJson());
  }

  Future<List<GoalModel>> fetchGoals() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    final snapshot = await _db.child(user.uid).get();
    if (!snapshot.exists) return [];

    final data = snapshot.value as Map<dynamic, dynamic>;
    return data.values
        .map((e) => GoalModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
