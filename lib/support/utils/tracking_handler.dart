import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/material.dart';

import '../../core/domain/entities/logger_metadata.dart';
import '../../shared/services/logger/logger_service.dart';

class TrackingHandler {
  TrackingHandler._();

  static Future<void> initTrackingRequest(BuildContext context) async {
    try {
      final status = await AppTrackingTransparency.trackingAuthorizationStatus;

      if (status != TrackingStatus.notDetermined || !context.mounted) return;

      await AppTrackingTransparency.requestTrackingAuthorization();
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao solicitar permissão de rastreamento',
        error: e,
        metadata: LoggerMetadata(
          resource: 'TrackingHandler',
          additionalData: {'action': 'request_tracking_authorization'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }
}
