import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart' as datadog;

/// Service for tracking Real User Monitoring (RUM) metrics
/// Provides comprehensive user experience and performance tracking
class RUMMetricsService {
  static final RUMMetricsService _instance = RUMMetricsService._internal();
  factory RUMMetricsService() => _instance;
  RUMMetricsService._internal();

  static datadog.DatadogRum? get _rum => datadog.DatadogSdk.instance.rum;

  // 📱 App Performance Metrics
  static void trackAppStart({
    required String appVersion,
    required String buildNumber,
    required Duration startTime,
    String? userId,
  }) {
    _rum?.addAction(
      datadog.RumActionType.custom,
      'app_start',
      {
        'app_version': appVersion,
        'build_number': buildNumber,
        'start_time_ms': startTime.inMilliseconds,
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  // 🔐 Authentication RUM Metrics
  static void trackLoginPerformance({
    required String email,
    required Duration duration,
    required bool success,
    String? provider,
    String? errorType,
    String? userId,
  }) {
    // RUM Action
    _rum?.addAction(
      datadog.RumActionType.custom,
      'login_performance',
      {
        'email': email,
        'duration_ms': duration.inMilliseconds,
        'success': success,
        'provider': provider ?? 'unknown',
        'error_type': errorType,
        'timestamp': DateTime.now().toIso8601String(),
      },
    );

    // Custom Metric for Metrics Explorer
    _rum?.addAction(
      datadog.RumActionType.custom,
      'login_performance_metric',
      {
        'metric_name': 'login_performance',
        'duration_ms': duration.inMilliseconds,
        'success': success,
        'provider': provider ?? 'unknown',
        'error_type': errorType,
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  // 📊 Screen Performance Metrics
  static void trackScreenPerformance({
    required String screenName,
    required Duration loadTime,
    required Duration renderTime,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    _rum?.addAction(
      datadog.RumActionType.custom,
      'screen_performance',
      {
        'screen_name': screenName,
        'load_time_ms': loadTime.inMilliseconds,
        'render_time_ms': renderTime.inMilliseconds,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  // 🌐 Network Performance Metrics
  static void trackNetworkPerformance({
    required String endpoint,
    required String method,
    required Duration duration,
    required int statusCode,
    required int responseSize,
    String? userId,
  }) {
    _rum?.addAction(
      datadog.RumActionType.custom,
      'network_performance',
      {
        'endpoint': endpoint,
        'method': method,
        'duration_ms': duration.inMilliseconds,
        'status_code': statusCode,
        'response_size_bytes': responseSize,
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  // 🎯 User Journey Metrics
  static void trackUserJourney({
    required String journeyStep,
    required String screen,
    required Duration timeOnScreen,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    _rum?.addAction(
      datadog.RumActionType.custom,
      'user_journey',
      {
        'journey_step': journeyStep,
        'screen': screen,
        'time_on_screen_ms': timeOnScreen.inMilliseconds,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  // ⚡ Error Tracking
  static void trackError({
    required String errorType,
    required String errorMessage,
    required String screen,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    _rum?.addError(
      errorMessage,
      datadog.RumErrorSource.source,
      attributes: {
        'error_type': errorType,
        'screen': screen,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  // 📱 Device Performance Metrics
  static void trackDevicePerformance({
    required String deviceModel,
    required String osVersion,
    required String appVersion,
    required double memoryUsage,
    required double cpuUsage,
    String? userId,
  }) {
    _rum?.addAction(
      datadog.RumActionType.custom,
      'device_performance',
      {
        'device_model': deviceModel,
        'os_version': osVersion,
        'app_version': appVersion,
        'memory_usage_mb': memoryUsage,
        'cpu_usage_percent': cpuUsage,
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  // 🎨 UI Performance Metrics
  static void trackUIPerformance({
    required String component,
    required Duration renderTime,
    required int widgetCount,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    _rum?.addAction(
      datadog.RumActionType.custom,
      'ui_performance',
      {
        'component': component,
        'render_time_ms': renderTime.inMilliseconds,
        'widget_count': widgetCount,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  // 🔄 Session Metrics
  static void trackSessionMetrics({
    required String userId,
    required Duration sessionDuration,
    required int screenViews,
    required int actions,
    Map<String, dynamic>? additionalData,
  }) {
    _rum?.addAction(
      datadog.RumActionType.custom,
      'session_metrics',
      {
        'user_id': userId,
        'session_duration_ms': sessionDuration.inMilliseconds,
        'screen_views': screenViews,
        'actions': actions,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  // 🚀 Feature Usage Metrics
  static void trackFeatureUsage({
    required String feature,
    required String action,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    _rum?.addAction(
      datadog.RumActionType.custom,
      'feature_usage',
      {
        'feature': feature,
        'action': action,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }

  // 📈 Business Metrics
  static void trackBusinessMetric({
    required String metricName,
    required double value,
    required String unit,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    _rum?.addAction(
      datadog.RumActionType.custom,
      'business_metric',
      {
        'metric_name': metricName,
        'value': value,
        'unit': unit,
        'timestamp': DateTime.now().toIso8601String(),
        ...?additionalData,
      },
    );
  }
}
