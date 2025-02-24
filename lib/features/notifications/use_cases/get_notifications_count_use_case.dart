import 'dart:async';

import '../../../api/routes/notification_routes.dart';

abstract class GetNotificationsCountUseCaseProtocol {
  Future<num> execute();
}

class GetNotificationsCountUseCase extends GetNotificationsCountUseCaseProtocol {
  final NotificationRoutesProtocol routes;

  GetNotificationsCountUseCase({required this.routes});

  @override
  Future<num> execute() async {
    return await routes.getNotificationsCount();
  }
}
