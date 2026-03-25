import 'package:get/get.dart';
import '../models/notification_model.dart';
import '../reporitory/notification_repo.dart';

class NotificationController extends GetxController {
  final NotificationRepository _repo = NotificationRepository();

  var notifications = <NotificationModel>[].obs;

  @override
  void onInit() {
    super.onInit();

    _repo.getNotificationsStream().listen((data) {
      notifications.assignAll(data);

      // Auto-delete notifications older than 24 hours
      _cleanupOldNotifications();
    });
  }

  Future<void> addNotification(NotificationModel tx) async {
    await _repo.addNotification(tx);
    _cleanupOldNotifications();
  }

  void _cleanupOldNotifications() {
    final now = DateTime.now();
    for (var tx in List<NotificationModel>.from(notifications)) {
      if (now.difference(tx.dateTime).inHours > 24) {
        deleteNotification(tx.id);
      }
    }
  }

  Future<void> editNotification(NotificationModel tx) async {
    await _repo.updateNotification(tx);
  }

  Future<void> deleteNotification(String id) async {
    await _repo.deleteNotification(id);
  }

  List<NotificationModel> get last24Hours => notifications
      .where((tx) => DateTime.now().difference(tx.dateTime).inHours <= 24)
      .toList();
}
