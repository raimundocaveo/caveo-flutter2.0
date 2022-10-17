import 'package:firebase_messaging/firebase_messaging.dart';

class CustomNotificationModel {
  int? id;
  String? title;
  String? body;
  String? payload;
  RemoteMessage? remoteMessage;

  CustomNotificationModel({this.id, this.title, this.body, this.payload, this.remoteMessage});
}
