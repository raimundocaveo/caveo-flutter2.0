import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:provider/provider.dart';
import '../../core/domain/entities/logger_metadata.dart';
import '../../shared/models/notification/custom_notification_model.dart';
import '../../shared/services/auth_service.dart';
import '../../shared/services/logger/logger_service.dart';
import '../../shared/services/notification/local_notification.dart';
import '../../shared/utils/launch_url.dart';
import 'mobile_router.dart';
import 'simulator_detector.dart';

class PushNotification {
  final messaging = FirebaseMessaging.instance;
  final authService = AuthService();

  Future<void> init() async {
    await _configureTerminated();
    await _configureForeground();
    await _configureBackground();
  }

  Future<bool> requestAuthentication() async {
    final settings = await messaging.requestPermission();
    return settings.authorizationStatus == AuthorizationStatus.authorized;
  }

  Future<void> saveToken(BuildContext context) async {
    final isSimulator = await SimulatorDetector.isSimulator;

    if (isSimulator) return;

    try {
      final authService = Provider.of<AuthService>(context, listen: false);

      final isAuthorized = await requestAuthentication();

      if (!isAuthorized) {
        return;
      }

      final token = await messaging.getToken();

      if (token == null || token.isEmpty) {
        return;
      }

      await authService.saveFirebasePushNotificationToken(token);

      messaging.onTokenRefresh.listen((newToken) {
        authService.saveFirebasePushNotificationToken(newToken);
      });

      await authService.registerDeviceTokenFirebase(token);

      messaging.onTokenRefresh.listen((newToken) {
        authService.registerDeviceTokenFirebase(newToken);
      });
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao salvar token de push',
        error: e,
        metadata: LoggerMetadata(
          resource: 'PushNotification',
          additionalData: {'action': 'save_token'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }

    final token = await messaging.getToken();

    if (token == null || token.isEmpty) {
      return;
    }

    await authService.saveFirebasePushNotificationToken(token);

    messaging.onTokenRefresh.listen((newToken) {
      authService.saveFirebasePushNotificationToken(newToken);
    });

    await authService.registerDeviceTokenFirebase(token);

    messaging.onTokenRefresh.listen((newToken) {
      authService.registerDeviceTokenFirebase(newToken);
    });
  }

  Future<void> _configureForeground() async {
    final isSimulator = await SimulatorDetector.isSimulator;

    if (isSimulator) return;

    final isAuthorized = await requestAuthentication();

    if (!isAuthorized) return;

    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;
      final android = message.notification?.android;

      if (notification == null || android == null) {
        return;
      }

      LocalNotification().showLocalNotification(
        CustomNotificationModel(
          id: android.hashCode,
          body: notification.body ?? '',
          title: notification.title ?? '',
          payload: jsonEncode(message.data),
        ),
      );
    });
  }

  Future<void> _configureBackground() async {
    final isAuthorized = await requestAuthentication();

    if (!isAuthorized) return;

    FirebaseMessaging.onMessageOpenedApp.listen(_messageHandler);
  }

  Future<void> _configureTerminated() async {
    final isAuthorized = await requestAuthentication();

    if (!isAuthorized) return;

    final initialMsg = await FirebaseMessaging.instance.getInitialMessage();

    _messageHandler(initialMsg);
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
