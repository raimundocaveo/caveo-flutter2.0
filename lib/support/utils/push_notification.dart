import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:provider/provider.dart';

import '../../shared/models/notification/custom_notification_model.dart';
import '../../shared/services/auth_service.dart';
import '../../shared/services/notification/local_notification.dart';
import '../../shared/utils/launch_url.dart';
import 'mobile_router.dart';

class PushNotification {
  final messaging = FirebaseMessaging.instance;

  Future<void> init(BuildContext context) async {
    await _saveToken(context);
    await _configureTerminated();
    await _configureForeground();
    await _configureBackground();
  }

  Future<bool> get _isAuthorized async {
    final settings = await messaging.requestPermission();
    return settings.authorizationStatus == AuthorizationStatus.authorized;
  }

  Future<void> _saveToken(BuildContext context) async {
    if (await _isAuthorized) {
      await messaging.getToken().then((token) {
        Provider.of<AuthService>(context, listen: false).registerDeviceTokenFirebase(token ?? '');
      });

      messaging.onTokenRefresh.listen((newToken) {
        Provider.of<AuthService>(context, listen: false).registerDeviceTokenFirebase(newToken);
      });
    }
  }

  Future<void> _configureForeground() async {
    if (await _isAuthorized) {
      FirebaseMessaging.onMessage.listen((message) {
        final notification = message.notification;
        final android = message.notification!.android;
        FlutterAppBadger.updateBadgeCount(1);
        if (notification != null && android != null) {
          LocalNotification().showLocalNotification(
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
  }

  Future<void> _configureBackground() async {
    if (await _isAuthorized) {
      FirebaseMessaging.onMessageOpenedApp.listen(_messageHandler);
    }
  }

  Future<void> _configureTerminated() async {
    if (await _isAuthorized) {
      final initialMsg = await FirebaseMessaging.instance.getInitialMessage();
      _messageHandler(initialMsg);
    }
  }

  void _messageHandler(RemoteMessage? message) {
    if (message == null || message.notification == null) return;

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
