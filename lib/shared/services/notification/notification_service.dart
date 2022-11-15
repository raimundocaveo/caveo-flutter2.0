import 'dart:convert';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_native_timezone/flutter_native_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../../support/utils/mobile_router.dart';
import '../../models/notification/custom_notification_model.dart';
import '../../utils/launch_url.dart';

class NotificationService {
  late FlutterLocalNotificationsPlugin localNotificationsPlugin;
  late AndroidNotificationDetails androidDetails;
  late IOSNotificationDetails iosDetails;

  NotificationService() {
    localNotificationsPlugin = FlutterLocalNotificationsPlugin();
    _setupAndroidDetails();
    _setupIOSDetails();
    _setupNotifications();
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

  Future<void> _setupNotifications() async {
    await _setupTimezone();
    await _initializeNotifications();
  }

  Future<void> _setupTimezone() async {
    tz.initializeTimeZones();
    final timeZoneName = await FlutterNativeTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timeZoneName));
  }

  Future<void> _initializeNotifications() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = IOSInitializationSettings();

    await localNotificationsPlugin.initialize(
      const InitializationSettings(
        android: android,
        iOS: ios,
      ),
      onSelectNotification: _onSelectNotification,
    );
  }

  void _onSelectNotification(String? payload) {
    final Map<String, dynamic> data = jsonDecode(payload!);

    final String linkExternal = data['link'] ?? '';

    if (linkExternal.isNotEmpty) {
      LaunchUrl.launchInBrowser(linkExternal);
    }

    if (data['route'] != null && data['route'].isNotEmpty) {
      MobileRouter.navigatorKey.currentState?.pushNamed(data['route'], arguments: data['body']);
    }
  }

  void showNotificationOnScheduled(CustomNotificationModel notification, Duration duration) {
    final date = DateTime.now().add(duration);

    localNotificationsPlugin.zonedSchedule(
      notification.id!,
      notification.title,
      notification.body,
      tz.TZDateTime.from(date, tz.local),
      NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      ),
      payload: notification.payload,
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  void showLocalNotification(CustomNotificationModel notification) {
    localNotificationsPlugin.show(
      notification.id!,
      notification.title,
      notification.body,
      NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      ),
      payload: notification.payload,
    );
  }

  Future<void> checkForNotifications() async {
    final details = await localNotificationsPlugin.getNotificationAppLaunchDetails();
    if (details != null && details.didNotificationLaunchApp) {
      _onSelectNotification(details.payload);
    }
  }
}
