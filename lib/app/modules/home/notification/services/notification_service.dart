import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import '../models/notification_model.dart';

class NotificationService {
  final DatabaseReference _db = FirebaseDatabase.instance.ref("notifications");

  Future<void> addNotification(NotificationModel notification) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(notification.id).set(notification.toJson());
  }

  Future<void> updateNotification(NotificationModel notification) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(notification.id).update(notification.toJson());
  }

  Future<void> deleteNotification(String id) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _db.child(user.uid).child(id).remove();
  }

  Future<List<NotificationModel>> fetchNotifications() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("User not logged in");

    final snapshot = await _db.child(user.uid).get();
    if (!snapshot.exists) return [];

    final data = Map<String, dynamic>.from(snapshot.value as Map);
    return data.values
        .map((e) => NotificationModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Stream<List<NotificationModel>> getNotificationsStream() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const Stream.empty();

    return _db.child(user.uid).onValue.map((event) {
      if (event.snapshot.value == null) return [];

      final data = Map<String, dynamic>.from(event.snapshot.value as Map);
      return data.values
          .map((e) => NotificationModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    });
  }
}
