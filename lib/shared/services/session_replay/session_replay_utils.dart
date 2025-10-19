import 'package:flutter/widgets.dart';

import '../logger/logger.dart';
import 'rum_session_tracker.dart';
import 'session_replay_service.dart';

class SessionReplayUtils {
  static Future<void> triggerForAuthError({
    required String errorMessage,
    required Object error,
    String? userId,
    String? screen,
    Map<String, dynamic>? request,
    Map<String, dynamic>? additionalData,
  }) async {
    await SessionReplayService.instance.handleError(
      errorType: 'authentication_error',
      errorMessage: errorMessage,
      error: error,
      userId: userId,
      screen: screen,
      request: request,
      additionalData: additionalData,
    );
  }

  static Future<void> triggerForNetworkError({
    required String errorMessage,
    required Object error,
    String? userId,
    String? screen,
    Map<String, dynamic>? request,
    Map<String, dynamic>? additionalData,
  }) async {
    await SessionReplayService.instance.handleError(
      errorType: 'network_error',
      errorMessage: errorMessage,
      error: error,
      userId: userId,
      screen: screen,
      request: request,
      additionalData: additionalData,
    );
  }

  static Future<void> triggerForApiError({
    required String errorMessage,
    required Object error,
    String? userId,
    String? screen,
    int? statusCode,
    Map<String, dynamic>? request,
    Map<String, dynamic>? additionalData,
  }) async {
    await SessionReplayService.instance.handleError(
      errorType: 'api_error',
      errorMessage: errorMessage,
      error: error,
      userId: userId,
      screen: screen,
      request: request,
      additionalData: {
        'status_code': statusCode,
        ...?additionalData,
      },
    );
  }

  static Future<void> triggerForValidationError({
    required String errorMessage,
    required Object error,
    String? userId,
    String? screen,
    List<String>? validationErrors,
    Map<String, dynamic>? request,
    Map<String, dynamic>? additionalData,
  }) async {
    await SessionReplayService.instance.handleError(
      errorType: 'validation_error',
      errorMessage: errorMessage,
      error: error,
      userId: userId,
      screen: screen,
      request: request,
      additionalData: {
        'validation_errors': validationErrors,
        ...?additionalData,
      },
    );
  }

  static Future<void> triggerForStorageError({
    required String errorMessage,
    required Object error,
    String? userId,
    String? screen,
    Map<String, dynamic>? request,
    Map<String, dynamic>? additionalData,
  }) async {
    await SessionReplayService.instance.handleError(
      errorType: 'storage_error',
      errorMessage: errorMessage,
      error: error,
      userId: userId,
      screen: screen,
      request: request,
      additionalData: additionalData,
    );
  }

  static Future<void> triggerForCriticalError({
    required String errorMessage,
    required Object error,
    String? userId,
    String? screen,
    String severity = 'high',
    Map<String, dynamic>? request,
    Map<String, dynamic>? additionalData,
  }) async {
    await SessionReplayService.instance.handleError(
      errorType: 'critical_error',
      errorMessage: errorMessage,
      error: error,
      userId: userId,
      screen: screen,
      request: request,
      additionalData: {
        'severity': severity,
        ...?additionalData,
      },
    );
  }

  static Future<void> startManualRecording({
    String? userId,
    String reason = 'manual_trigger',
  }) async {
    await SessionReplayService.instance.forceStartRecording(
      userId: userId,
      reason: reason,
    );
  }

  static Future<void> stopRecording({
    String? userId,
    String reason = 'manual_stop',
  }) async {
    await SessionReplayService.instance.stopRecording(
      userId: userId,
      reason: reason,
    );
  }

  static bool get isRecording => SessionReplayService.instance.isRecording;

  static bool get hasErrorOccurred =>
      SessionReplayService.instance.hasErrorOccurred;

  static Map<String, dynamic> getStatus() =>
      SessionReplayService.instance.getStatus();

  static void trackScreenChange({
    required String newScreen,
    String? userId,
  }) {
    RumSessionTracker.instance.trackScreenChange(
      newScreen: newScreen,
      userId: userId,
    );
  }

  static void addCustomEvent({
    required String eventName,
    Map<String, dynamic>? attributes,
    String? userId,
  }) {
    RumSessionTracker.instance.addCustomEvent(
      eventName: eventName,
      attributes: attributes,
      userId: userId,
    );
  }

  static void startDatadogRecording() {
    SessionReplayService.instance.startDatadogRecording();
  }

  static void stopDatadogRecording() {
    SessionReplayService.instance.stopDatadogRecording();
  }

  static void handleAppLifecycleChange(AppLifecycleState state) {
    RumSessionTracker.instance.handleAppLifecycleChange(state);
  }

  static void logStatus({String? userId}) {
    final status = getStatus();
    LoggerService.info(
      'Session Replay Status',
      metadata: LoggerMetadata(
        resource: 'SessionReplayUtils',
        userId: userId,
        additionalData: {'action': 'get_status'},
        response: status,
      ),
    );
  }
}
