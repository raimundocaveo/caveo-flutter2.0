import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
// ...existing code...

import '../../../shared/utils/loading_notifier.dart';
import '../models/notification.dart' as notification_item;
import '../use_cases/get_notification_by_id_use_case.dart';
import '../use_cases/read_notification_by_id_use_case.dart';

class NotificationDetailsViewModel extends ChangeNotifier {
  final GetNotificationByIdUseCase getNotificationByIdUseCase;
  final ReadNotificationByIdUseCase readNotificationByIdUseCase;

  final LoadingNotifier loadingNotifier = LoadingNotifier();

  NotificationDetailsViewModel({
    required this.getNotificationByIdUseCase,
    required this.readNotificationByIdUseCase,
  });

  notification_item.Notification? _notification;

  notification_item.Notification? get notification => _notification;

  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  Future<void> fetchNotification(String notificationId) async {
    loadingNotifier.setLoadingState('page_loader', true);

    try {
      _notification = await getNotificationByIdUseCase.execute(
        notificationId: notificationId,
      );

      await readNotificationByIdUseCase.execute(
        notificationId: notificationId,
      );

      notifyListeners();
    } on DioException catch (e, stackTrace) {
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace);

    } finally {
      loadingNotifier.setLoadingState('page_loader', false);
    }
  }
}
