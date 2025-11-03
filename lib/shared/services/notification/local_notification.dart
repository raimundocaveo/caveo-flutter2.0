import 'dart:convert';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../../support/utils/mobile_router.dart';
import '../../models/notification/custom_notification_model.dart';
import '../../utils/launch_url.dart';

class LocalNotification {
  late FlutterLocalNotificationsPlugin localNotificationsPlugin;
  late AndroidNotificationDetails androidDetails;
  late DarwinNotificationDetails iosDetails;

  //INIT
  LocalNotification() {
    _setupPlugin();
    _setupIOSDetails();
    _setupAndroidDetails();
    _initializeNotifications();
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

  void _setupPlugin() {
    localNotificationsPlugin = FlutterLocalNotificationsPlugin();
  }

  void _setupAndroidDetails() {
    androidDetails = const AndroidNotificationDetails(
      'notification_caveo',
      'notification',
      priority: Priority.max,
      importance: Importance.max,
      channelDescription: 'Canal de Notificações',
    );
  }

  void _setupIOSDetails() {
    iosDetails = const DarwinNotificationDetails(
      badgeNumber: 1,
      subtitle: 'Caveo',
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      threadIdentifier: 'Caveo App',
    );
  }

  Future<void> _initializeNotifications() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    // Ajuste: use iosDetails já configurado
    await localNotificationsPlugin.initialize(
      const InitializationSettings(
        android: android,
        iOS: DarwinInitializationSettings(),
      ),
      onDidReceiveNotificationResponse: (response) {
        _onSelectNotification(response.payload);
      },
    );
  }

  void _onSelectNotification(String? payload) {
    if (payload == null || payload.isEmpty) return;
    final Map<String, dynamic> data = jsonDecode(payload);
    final String linkExternal = data['link'] ?? '';

    if (linkExternal.isNotEmpty) {
      LaunchUrl.launchInBrowser(linkExternal);
    }

    if (data['route'] != null && data['route'].isNotEmpty) {
      MobileRouter.navigatorKey.currentState?.pushNamed(
        data['route'],
        arguments: data['body'],
      );
    }
  }
}
