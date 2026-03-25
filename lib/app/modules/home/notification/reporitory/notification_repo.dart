import '../models/notification_model.dart';
import '../services/notification_service.dart';

class NotificationRepository {
  final NotificationService _service = NotificationService();

  Future<void> addNotification(NotificationModel tx) => _service.addNotification(tx);

  Future<void> updateNotification(NotificationModel tx) => _service.updateNotification(tx);

  Future<void> deleteNotification(String id) => _service.deleteNotification(id);

  Stream<List<NotificationModel>> getNotificationsStream() => _service.getNotificationsStream();
}
