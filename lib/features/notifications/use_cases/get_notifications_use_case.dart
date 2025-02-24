import 'dart:async';

import '../../../api/routes/notification_routes.dart';
import '../models/notification.dart';

abstract class GetNotificationsUseCaseProtocol {
  Future<List<Notification>> execute();
}

class GetNotificationsUseCase extends GetNotificationsUseCaseProtocol {
  final NotificationRoutesProtocol routes;

  GetNotificationsUseCase({required this.routes});

  @override
  Future<List<Notification>> execute() async {
    final List<dynamic> response = await routes.getNotifications();
    return response.map((json) => Notification.fromMap(json as Map<String, dynamic>)).toList();
  }
}
