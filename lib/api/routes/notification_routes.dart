import 'dart:async';
import '../setup/api_host.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class NotificationRoutesProtocol {
  Future<dynamic> getNotifications();
  Future<dynamic> getNotificationsCount();
  Future<dynamic> getNotificationById({required String notificationId});
  Future<void> readNotifications(List<String> notificationIds);
  Future<void> readNotificationById({required String notificationId});
}

class NotificationRoutes extends NotificationRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  Future<dynamic> getNotifications() async {
    final endpoint = Endpoint(
      external: true,
      path: '${ApiHost.communicationServiceBaseUrl}/push-notification/list',
      method: Method.get,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getNotificationsCount() async {
    final endpoint = Endpoint(
      external: true,
      path: '${ApiHost.communicationServiceBaseUrl}/push-notification/count',
      method: Method.get,
      queryParameters: {
        'read': false,
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getNotificationById({required String notificationId}) async {
    final endpoint = Endpoint(
      external: true,
      path: '${ApiHost.communicationServiceBaseUrl}/push-notification/notification/$notificationId/',
      method: Method.get,
      queryParameters: {
        'notificationId': notificationId,
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> readNotifications(List<String> notificationIds) async {
    final endpoint = Endpoint(
      external: true,
      path: '${ApiHost.communicationServiceBaseUrl}/push-notification/read',
      method: Method.post,
      data: {
        'notificationIds': notificationIds,
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<void> readNotificationById({required String notificationId}) async {
    final endpoint = Endpoint(
      external: true,
      path: '${ApiHost.communicationServiceBaseUrl}/push-notification/notification/$notificationId/read',
      method: Method.post,
      queryParameters: {
        'notificationId': notificationId,
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }
}
