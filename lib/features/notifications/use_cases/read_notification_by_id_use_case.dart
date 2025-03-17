import 'dart:async';

import '../../../api/routes/notification_routes.dart';

abstract class ReadNotificationByIdUseCaseProtocol {
  Future<void> execute({ required String notificationId });
}

class ReadNotificationByIdUseCase extends ReadNotificationByIdUseCaseProtocol {
  final NotificationRoutesProtocol routes;

  ReadNotificationByIdUseCase({required this.routes});

  @override
  Future<void> execute({ required String notificationId }) async {
    return await routes.readNotificationById(notificationId: notificationId);
  }
}
