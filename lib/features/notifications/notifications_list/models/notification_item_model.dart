import '../../models/notification.dart';

class NotificationItemModel {
  final String id;
  final String title;
  final DateTime createdAt;
  final String description;
  final bool read;
  bool isSelected;

  NotificationItemModel({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.description,
    required this.read,
    this.isSelected = false,
  });

  void toggleSelection() {
    isSelected = !isSelected;
  }

  factory NotificationItemModel.fromNotification(Notification notification) {
    return NotificationItemModel(
      id: notification.id,
      title: notification.notificationData.title,
      createdAt: notification.createdAt,
      description: notification.notificationData.body,
      read: notification.read,
    );
  }
  
  NotificationItemModel copyWith({
    String? id,
    String? title,
    DateTime? createdAt,
    String? description,
    bool? read,
    bool? isSelected,
  }) {
    return NotificationItemModel(
      id: id ?? this.id,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      description: description ?? this.description,
      read: read ?? this.read,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
