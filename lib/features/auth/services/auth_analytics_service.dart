import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart' as datadog;

class AuthAnalyticsService {
  static final AuthAnalyticsService _instance =
      AuthAnalyticsService._internal();
  factory AuthAnalyticsService() => _instance;
  AuthAnalyticsService._internal();

  static void trackAuthPerformance({
    required String operation,
    required Duration duration,
    required bool success,
    String? userId,
    String? email,
    Map<String, dynamic>? additionalData,
  }) {
    // RUM Tracking
    datadog.DatadogSdk.instance.rum?.addAction(
      datadog.RumActionType.custom,
      'auth_performance',
      {
        'operation': operation,
        'duration_ms': duration.inMilliseconds,
        'success': success,
        'email': email,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  static void trackAuthMethodUsage({
    required String method,
    required String operation,
    required bool success,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    // RUM Tracking
    datadog.DatadogSdk.instance.rum?.addAction(
      datadog.RumActionType.custom,
      'auth_method_usage',
      {
        'method': method,
        'operation': operation,
        'success': success,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  static void trackUserAuthPattern({
    required String userId,
    required String pattern,
    required String severity,
    Map<String, dynamic>? additionalData,
  }) {
    // RUM Tracking
    datadog.DatadogSdk.instance.rum?.addAction(
      datadog.RumActionType.custom,
      'auth_user_pattern',
      {
        'pattern': pattern,
        'severity': severity,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  static void trackAuthFunnelStep({
    required String step,
    required String screen,
    String? userId,
    String? email,
    Map<String, dynamic>? additionalData,
  }) {
    // RUM Tracking
    datadog.DatadogSdk.instance.rum?.addAction(
      datadog.RumActionType.custom,
      'auth_funnel_step',
      {
        'step': step,
        'screen': screen,
        'email': email,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  static void trackAuthErrorCategory({
    required String category,
    required String errorType,
    required String screen,
    String? userId,
    String? email,
    Map<String, dynamic>? additionalData,
  }) {
    // RUM Error Tracking
    datadog.DatadogSdk.instance.rum?.addError(
      'Auth Error: $errorType',
      datadog.RumErrorSource.source,
      attributes: {
        'category': category,
        'error_type': errorType,
        'screen': screen,
        'email': email,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  static void trackSessionActivity({
    required String userId,
    required String activity,
    Duration? sessionDuration,
    Map<String, dynamic>? additionalData,
  }) {
    // RUM Session Tracking
    datadog.DatadogSdk.instance.rum?.addAction(
      datadog.RumActionType.custom,
      'session_activity',
      {
        'user_id': userId,
        'activity': activity,
        'session_duration_ms': sessionDuration?.inMilliseconds,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  static void trackAuthFeatureUsage({
    required String feature,
    required String action,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    // RUM Tracking
    datadog.DatadogSdk.instance.rum?.addAction(
      datadog.RumActionType.custom,
      'auth_feature_usage',
      {
        'feature': feature,
        'action': action,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  static void trackAuthSecurityEvent({
    required String event,
    required String severity,
    String? userId,
    String? email,
    Map<String, dynamic>? additionalData,
  }) {
    // RUM Error Tracking
    datadog.DatadogSdk.instance.rum?.addError(
      'Auth Security Event: $event',
      datadog.RumErrorSource.source,
      attributes: {
        'event': event,
        'severity': severity,
        'email': email,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  static void trackAuthABTest({
    required String testName,
    required String variant,
    required String event,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    // RUM Tracking
    datadog.DatadogSdk.instance.rum?.addAction(
      datadog.RumActionType.custom,
      'auth_ab_test',
      {
        'test_name': testName,
        'variant': variant,
        'event': event,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  static void trackAuthUserJourney({
    required String journeyStep,
    required String screen,
    String? userId,
    String? email,
    Map<String, dynamic>? additionalData,
  }) {
    // RUM Tracking
    datadog.DatadogSdk.instance.rum?.addAction(
      datadog.RumActionType.custom,
      'auth_user_journey',
      {
        'journey_step': journeyStep,
        'screen': screen,
        'email': email,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  static void trackAuthDeviceInfo({
    required String userId,
    required String deviceType,
    required String platform,
    String? deviceId,
    Map<String, dynamic>? additionalData,
  }) {
    // RUM Tracking
    datadog.DatadogSdk.instance.rum?.addAction(
      datadog.RumActionType.custom,
      'auth_device_info',
      {
        'device_type': deviceType,
        'platform': platform,
        'device_id': deviceId,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }
}
