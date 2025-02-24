import 'dart:async';

import '../../../api/routes/notification_routes.dart';

abstract class ReadNotificationsUseCaseProtocol {
  Future<void> execute(List<String> notificationIds);
}

class ReadNotificationsUseCase extends ReadNotificationsUseCaseProtocol {
  final NotificationRoutesProtocol routes;

  ReadNotificationsUseCase({required this.routes});

  @override
  Future<void> execute(List<String> notificationIds) async {
    return await routes.readNotifications(notificationIds);
  }
}
