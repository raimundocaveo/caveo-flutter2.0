import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../core/domain/entities/logger_metadata.dart';
import '../../../shared/services/logger/logger_service.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../use_cases/get_notifications_use_case.dart';
import '../use_cases/read_notifications_use_case.dart';
import 'models/notification_item_model.dart';

class NotificationsViewModel extends ChangeNotifier {
  final GetNotificationsUseCase _getNotificationsUseCase;
  final ReadNotificationsUseCase _readNotificationsUseCase;

  final LoadingNotifier loadingNotifier = LoadingNotifier();

  NotificationsViewModel({
    required GetNotificationsUseCase getNotificationsUseCase,
    required ReadNotificationsUseCase readNotificationsUseCase,
  })  : _getNotificationsUseCase = getNotificationsUseCase,
        _readNotificationsUseCase = readNotificationsUseCase;

  final List<NotificationItemModel> _notifications = [];

  List<NotificationItemModel> get notifications => _notifications;

  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  bool get isUpdatingNotificationsRead =>
      loadingNotifier.getLoadingState('updating_notifications_read');

  void toggleSelection(int index) {
    _notifications[index].toggleSelection();
    notifyListeners();
  }

  Future<void> fetchNotifications() async {
    loadingNotifier.setLoadingState('page_loader', true);

    try {
      final fetchedNotifications = await _getNotificationsUseCase.execute();

      _notifications
        ..clear()
        ..addAll(
          fetchedNotifications.map((notification) =>
              NotificationItemModel.fromNotification(notification)),
        );

      notifyListeners();
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar notificações',
        error: e,
        metadata: LoggerMetadata(
          resource: 'NotificationsViewModel',
          additionalData: {'action': 'fetch_notifications'},
          response: {
            'error_message': e.response?.data?['message'],
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } finally {
      loadingNotifier.setLoadingState('page_loader', false);
    }
  }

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

      await _readNotificationsUseCase.execute(
        _notifications
            .where((notification) => notification.isSelected)
            .map((notification) => notification.id)
            .toList(),
      );

      _notifications.clear();
      _notifications.addAll(updatedNotifications);

      notifyListeners();
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao atualizar notificações',
        error: e,
        metadata: LoggerMetadata(
          resource: 'NotificationsViewModel',
          additionalData: {'action': 'read_notifications'},
          response: {
            'error_message': e.response?.data?['message'],
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } finally {
      loadingNotifier.setLoadingState('updating_notifications_read', false);
    }
  }

  Future<void> onPageRefresh() async {
    await fetchNotifications();
  }
}
