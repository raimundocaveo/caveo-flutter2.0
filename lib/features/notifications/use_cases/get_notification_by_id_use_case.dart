import 'dart:async';

import '../../../api/routes/notification_routes.dart';
import '../models/notification.dart';

abstract class GetNotificationByIdUseCaseProtocol {
  Future<Notification> execute({required String notificationId});
}

class GetNotificationByIdUseCase extends GetNotificationByIdUseCaseProtocol {
  final NotificationRoutesProtocol routes;

  GetNotificationByIdUseCase({required this.routes});

  @override
  Future<Notification> execute({required String notificationId}) async {
    final dynamic response = await routes.getNotificationById(notificationId: notificationId);
    return Notification.fromJson(response);
  }
}
