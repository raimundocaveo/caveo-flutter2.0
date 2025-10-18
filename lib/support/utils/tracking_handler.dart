import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/material.dart';

class TrackingHandler {
  TrackingHandler._();

  static Future<void> initTrackingRequest(BuildContext context) async {
    try {
      final status = await AppTrackingTransparency.trackingAuthorizationStatus;

      if (status != TrackingStatus.notDetermined || !context.mounted) return;

      await AppTrackingTransparency.requestTrackingAuthorization();
    } on Exception catch (e, s) {
      debugPrint('error: $e');
      debugPrint('stack trace: $s');
    }
  }
}
