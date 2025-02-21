import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../shared/utils/loading_notifier.dart';
import '../use_cases/get_notifications_use_case.dart';
import '../use_cases/read_notifications_use_case.dart';
import 'models/notification_item_model.dart';
import 'notifications_view.dart';

class NotificationsViewModel extends NotificationsProtocol {
  final GetNotificationsUseCase getNotificationsUseCase;
  final ReadNotificationsUseCase readNotificationsUseCase;

  @override
  final LoadingNotifier loadingNotifier = LoadingNotifier();

  NotificationsViewModel({
    required this.getNotificationsUseCase,
    required this.readNotificationsUseCase,
  });

  final List<NotificationItemModel> _notifications = [];

  @override
  List<NotificationItemModel> get notifications => _notifications;

  @override
  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  @override
  bool get isUpdatingNotificationsRead => loadingNotifier.getLoadingState('updating_notifications_read');

  @override
  void toggleSelection(int index) {
    _notifications[index].toggleSelection();
    notifyListeners();
  }

  @override
  Future<void> fetchNotifications() async {
    loadingNotifier.setLoadingState('page_loader', true);

    try {
      final fetchedNotifications = await getNotificationsUseCase.execute();

      _notifications
        ..clear()
        ..addAll(
          fetchedNotifications.map((notification) => NotificationItemModel.fromNotification(notification)),
        );

      notifyListeners();
    } on DioException catch (e) {
      debugPrint('Error fetching notifications: $e');
    } finally {
      loadingNotifier.setLoadingState('page_loader', false);
    }
  }

  @override
  Future<void> readNotifications() async {
    loadingNotifier.setLoadingState('updating_notifications_read', true);

    try {
      final updatedNotifications = _notifications.map((notification) {
        if (_notifications.every((notification) => !notification.isSelected)) {
          return notification.copyWith(read: true, isSelected: false);
        }

        if (notification.isSelected) {
          return notification.copyWith(read: true, isSelected: false);
        }

        return notification;
      }).toList();

      await readNotificationsUseCase.execute(
        _notifications.where((notification) => notification.isSelected).map((notification) => notification.id).toList(),
      );

      _notifications.clear();
      _notifications.addAll(updatedNotifications);

      notifyListeners();
    } on DioException catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
    } finally {
      loadingNotifier.setLoadingState('updating_notifications_read', false);
    }
  }

  @override
  Future<void> onPageRefresh() async {
    await fetchNotifications();
  }
}
