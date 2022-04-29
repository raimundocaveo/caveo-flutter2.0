import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/notification/custom_notification_model.dart';
import '../../routes/app_routes.dart';
import '../auth_service.dart';
import 'notification_service.dart';

class CloudMessagingService {
  final NotificationService _notificationService;

  CloudMessagingService(this._notificationService);

  Future<void> initialize(context) async {
    final messaging = FirebaseMessaging.instance;

    await messaging.setForegroundNotificationPresentationOptions(
      badge: true,
      sound: true,
      alert: true,
    );

    await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    final token = await getDeviceFirebaseToken();
    await _saveTokentoDataBase(context, token);
    messaging.onTokenRefresh.listen((newToken) => _saveTokentoDataBase(context, token));
    _onMessage();
    _onMessageOpenedApp();
  }

  Future<void> _saveTokentoDataBase(BuildContext context, String token) async {
    Provider.of<AuthService>(context, listen: false).registerDeviceTokenFirebase(token);
  }

  Future<String> getDeviceFirebaseToken() async {
    final tokenFirebase = await FirebaseMessaging.instance.getToken();
    debugPrint('TOKEN FIREBASE=========================: $tokenFirebase');
    return tokenFirebase;
  }

  void _onMessage() {
    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;
      final android = message.notification.android;

      //final ios = message.notification.apple;

      if (notification != null && android != null) {
        _notificationService.showLocalNotification(
          CustomNotificationModel(
            id: android.hashCode,
            title: notification.title,
            body: notification.body,
            payload: message.data['route'] ?? '',
          ),
        );
      }
    });
  }

  void _onMessageOpenedApp() {
    FirebaseMessaging.onMessageOpenedApp.listen(_goToPageAfterMessage);
  }

  void _goToPageAfterMessage(message) {
    final String route = message.data['route'] ?? '';
    final splitRoute = '/' + route.split('/').first;
    if (route.isNotEmpty) {
      AppRoutes.navigatorKey?.currentState?.pushNamed(splitRoute);
    }
  }
}
