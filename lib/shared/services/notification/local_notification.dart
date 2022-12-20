import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../models/notification/custom_notification_model.dart';

class LocalNotification {
  late FlutterLocalNotificationsPlugin localNotificationsPlugin;
  late AndroidNotificationDetails androidDetails;
  late IOSNotificationDetails iosDetails;

  LocalNotification() {
    localNotificationsPlugin = FlutterLocalNotificationsPlugin();
    _setupAndroidDetails();
    _setupIOSDetails();
  }

  void showLocalNotification(CustomNotificationModel notification) {
    localNotificationsPlugin.show(
      notification.id ?? -1,
      notification.title,
      notification.body,
      NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      ),
      payload: notification.payload,
    );
  }

  void _setupAndroidDetails() {
    androidDetails = const AndroidNotificationDetails(
      'notification_caveo',
      'notification',
      channelDescription: 'Canal de Notificações',
      importance: Importance.max,
      priority: Priority.max,
    );
  }

  void _setupIOSDetails() {
    iosDetails = const IOSNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      badgeNumber: 1,
      subtitle: 'Caveo',
      threadIdentifier: 'Caveo App',
    );
  }
}
