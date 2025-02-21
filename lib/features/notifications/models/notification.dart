class NotificationData {
  final String title;
  final String body;
  final String route;

  NotificationData({
    required this.title,
    required this.body,
    required this.route,
  });

  factory NotificationData.fromMap(Map<String, dynamic> map) {
    return NotificationData(
      title: map['notification']?['title'] ?? '',
      body: map['notification']?['body'] ?? '',
      route: map['data']?['route'] ?? '',
    );
  }
}

class Notification {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final NotificationData notificationData;
  final bool read;

  Notification({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.notificationData,
    this.read = false,
  });

  factory Notification.fromMap(Map<String, dynamic> map) {
    return Notification(
      id: map['id'],
      createdAt: DateTime.parse(map['created_at']),
      updatedAt: DateTime.parse(map['updated_at']),
      notificationData: NotificationData.fromMap(map['data']),
      read: map['read'] ?? false,
    );
  }

  factory Notification.fromJson(Map<String, dynamic> json) {
    return Notification(
      id: json['id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      notificationData: NotificationData.fromMap(json['data']),
      read: json['read'] ?? false,
    );
  }
}
