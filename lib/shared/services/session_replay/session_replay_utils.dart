import 'package:flutter/widgets.dart';

import '../logger/logger.dart';
import 'session_replay_service.dart';
import 'rum_session_tracker.dart';

/// Utility class for easy session replay management
/// Provides convenient methods to trigger session replay from anywhere in the app
class SessionReplayUtils {
  /// Trigger session replay for authentication errors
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

  /// Trigger session replay for network errors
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

  /// Trigger session replay for API errors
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

  /// Trigger session replay for validation errors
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

  /// Trigger session replay for storage errors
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

  /// Trigger session replay for critical errors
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

  /// Manually start session replay (for testing or specific scenarios)
  static Future<void> startManualRecording({
    String? userId,
    String reason = 'manual_trigger',
  }) async {
    await SessionReplayService.instance.forceStartRecording(
      userId: userId,
      reason: reason,
    );
  }

  /// Stop current session replay recording
  static Future<void> stopRecording({
    String? userId,
    String reason = 'manual_stop',
  }) async {
    await SessionReplayService.instance.stopRecording(
      userId: userId,
      reason: reason,
    );
  }

  /// Check if session replay is currently recording
  static bool get isRecording => SessionReplayService.instance.isRecording;

  /// Check if an error has occurred recently
  static bool get hasErrorOccurred =>
      SessionReplayService.instance.hasErrorOccurred;

  /// Get current session replay status
  static Map<String, dynamic> getStatus() =>
      SessionReplayService.instance.getStatus();

  /// Track screen changes and handle automatic stopping
  static void trackScreenChange({
    required String newScreen,
    String? userId,
  }) {
    RumSessionTracker.instance.trackScreenChange(
      newScreen: newScreen,
      userId: userId,
    );
  }

  /// Add custom event to current RUM session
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

  /// Start Datadog session replay recording manually
  static void startDatadogRecording() {
    SessionReplayService.instance.startDatadogRecording();
  }

  /// Stop Datadog session replay recording manually
  static void stopDatadogRecording() {
    SessionReplayService.instance.stopDatadogRecording();
  }

  /// Handle app lifecycle changes for automatic stopping
  static void handleAppLifecycleChange(AppLifecycleState state) {
    RumSessionTracker.instance.handleAppLifecycleChange(state);
  }

  /// Log session replay status for debugging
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
