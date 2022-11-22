import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:provider/provider.dart';

import '../../../support/utils/mobile_router.dart';
import '../../models/notification/custom_notification_model.dart';
import '../../utils/launch_url.dart';
import '../auth_service.dart';
import 'notification_service.dart';

class CloudMessagingService {
  final NotificationService _notificationService;

  CloudMessagingService(this._notificationService);

  Future<void> initialize(context) async {
    final messaging = FirebaseMessaging.instance;
    await messaging.setForegroundNotificationPresentationOptions(badge: true, sound: true, alert: true);
    await messaging.requestPermission();

    final token = await getDeviceFirebaseToken();
    await _saveTokentoDataBase(context, token);
    messaging.onTokenRefresh.listen((newToken) => _saveTokentoDataBase(context, token));
    _onMessageListen();
    _onMessageOpen();

    await messaging.getInitialMessage().then((value) {
      if (value != null) {
        final payload = json.encode(value.data);

        _onSelectNotification(payload);
      }
    });
  }

  void _onSelectNotification(String? payload) {
    final Map<String, dynamic> data = jsonDecode(payload!);

    final String linkExternal = data['link'] ?? '';

    if (linkExternal.isNotEmpty) {
      LaunchUrl.launchInBrowser(linkExternal);
    }

    if (data['route'] != null && data['route'].isNotEmpty && data['body'].isNotEmpty) {
      MobileRouter.navigatorKey.currentState?.pushNamed(data['route'], arguments: data['body']);
    }
  }

  Future<void> _saveTokentoDataBase(BuildContext context, String token) async {
    await Provider.of<AuthService>(context, listen: false).registerDeviceTokenFirebase(token);
  }

  Future<String> getDeviceFirebaseToken() async {
    final tokenFirebase = await FirebaseMessaging.instance.getToken();
    return tokenFirebase!;
  }

  void _onMessageListen() {
    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;
      final android = message.notification!.android;
      FlutterAppBadger.updateBadgeCount(1);
      if (notification != null && android != null) {
        _notificationService.showLocalNotification(
          CustomNotificationModel(
            id: android.hashCode,
            body: notification.body ?? '',
            title: notification.title ?? '',
            payload: jsonEncode(message.data),
          ),
        );
      }
    });
  }

  void _onMessageOpen() {
    FirebaseMessaging.onMessageOpenedApp.listen(goToPageAfterMessage);
  }

  static void goToPageAfterMessage(RemoteMessage message) {
    FlutterAppBadger.removeBadge();
    final String route = message.data['route'] ?? '';
    final String linkExternal = message.data['link'] ?? '';

    final String body = message.data['body'] ?? '';

    if (linkExternal.isNotEmpty) {
      LaunchUrl.launchInBrowser(linkExternal);
    }
    if (route.isNotEmpty && body.isNotEmpty && linkExternal.isEmpty) {
      MobileRouter.navigatorKey.currentState?.pushNamed(route, arguments: body);
    }
  }
}
