import 'package:flutter/material.dart';

import '../../api/routes/notification_routes.dart';
import 'notification_details/notification_details_view.dart';
import 'notification_details/notification_details_view_model.dart';
import 'notifications_list/notifications_view.dart';
import 'notifications_list/notifications_view_model.dart';
import 'use_cases/get_notification_by_id_use_case.dart';
import 'use_cases/get_notifications_use_case.dart';
import 'use_cases/read_notification_by_id_use_case.dart';
import 'use_cases/read_notifications_use_case.dart';

class NotificationsFactory {
  static const String notificationsListRoute = '/notifications';
  static const String notificationDetailsRoute = '/notification-details';
  static final NotificationRoutes notificationRoutes = NotificationRoutes();

  static StatefulWidget notificationsList() {
    final getNotificationsUseCase = GetNotificationsUseCase(routes: notificationRoutes);
    final readNotificationsUseCase = ReadNotificationsUseCase(routes: notificationRoutes);

    final viewModel = NotificationsViewModel(
      getNotificationsUseCase: getNotificationsUseCase,
      readNotificationsUseCase: readNotificationsUseCase,
    );

    return NotificationsView(viewModel: viewModel);
  }

  static StatefulWidget notificationDetails(String notificationId) {
    final getNotificationByIdUseCase = GetNotificationByIdUseCase(routes: notificationRoutes);
    final readNotificationByIdUseCase = ReadNotificationByIdUseCase(routes: notificationRoutes);

    final viewModel = NotificationDetailsViewModel(
      getNotificationByIdUseCase: getNotificationByIdUseCase,
      readNotificationByIdUseCase: readNotificationByIdUseCase,
    );

    return NotificationDetailsView(
      viewModel: viewModel,
      notificationId: notificationId,
    );
  }
}
