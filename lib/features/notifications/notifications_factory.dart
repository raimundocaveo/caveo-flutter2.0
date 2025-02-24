import 'package:flutter/material.dart';

import '../../api/routes/notification_routes.dart';
import 'notification_details/notification_details_view.dart';
import 'notifications_list/notifications_view.dart';

class NotificationsFactory {
  static const String notificationsListRoute = '/notifications';
  static const String notificationDetailsRoute = '/notification-details';
  static final NotificationRoutes notificationRoutes = NotificationRoutes();

  static StatefulWidget notificationsList() {
    return const NotificationsView();
  }

  static StatefulWidget notificationDetails(String notificationId) {
    return NotificationDetailsView(notificationId: notificationId);
  }
}
