import '../../../../shared/services/logger/logger.dart';
import 'auth_analytics_service.dart';

/// Simplified Datadog integration service for authentication monitoring
/// Uses only our custom logger and analytics service (Datadog integration via logger)
class AuthDatadogSimple {
  static final AuthDatadogSimple _instance = AuthDatadogSimple._internal();
  factory AuthDatadogSimple() => _instance;
  AuthDatadogSimple._internal();

  /// Track authentication user action
  static void trackAuthUserAction({
    required String action,
    required String screen,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    // Log to our custom logger (which sends to Datadog)
    LoggerService.logUserAction(
      action: action,
      screen: screen,
      userId: userId,
      additionalData: additionalData,
    );
  }

  /// Track authentication error
  static void trackAuthError({
    required String errorMessage,
    required String errorType,
    required String screen,
    String? userId,
    String? email,
    Object? error,
    Map<String, dynamic>? additionalData,
  }) {
    // Log to our custom logger (which sends to Datadog)
    LoggerService.error(
      errorMessage,
      error: error,
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ERROR',
        userId: userId,
        additionalData: {
          'errorType': errorType,
          'screen': screen,
          'email': email,
          ...?additionalData,
        },
      ),
    );
  }

  /// Track authentication performance
  static void trackAuthPerformance({
    required String operation,
    required Duration duration,
    required bool success,
    String? userId,
    String? email,
    Map<String, dynamic>? additionalData,
  }) {
    // Track in our analytics service
    AuthAnalyticsService.trackAuthPerformance(
      operation: operation,
      duration: duration,
      success: success,
      userId: userId,
      email: email,
      additionalData: additionalData,
    );
  }

  /// Track authentication view
  static void trackAuthView({
    required String viewName,
    required String screen,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    // Log view tracking
    LoggerService.info(
      'Visualização rastreada: $viewName',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_VIEW',
        userId: userId,
        additionalData: {
          'view_name': viewName,
          'screen': screen,
          ...?additionalData,
        },
      ),
    );
  }

  /// Stop tracking authentication view
  static void stopAuthView({
    required String viewName,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    // Log view stop tracking
    LoggerService.info(
      'Visualização parada: $viewName',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_VIEW',
        userId: userId,
        additionalData: {
          'view_name': viewName,
          'action': 'stop',
          ...?additionalData,
        },
      ),
    );
  }

  /// Track authentication session start
  static void trackAuthSessionStart({
    required String userId,
    required String email,
    Map<String, dynamic>? additionalData,
  }) {
    // Log session start
    LoggerService.info(
      'Sessão de autenticação iniciada',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_SESSION',
        userId: userId,
        additionalData: {
          'email': email,
          'action': 'session_start',
          'login_time': DateTime.now().toIso8601String(),
          'session_type': 'authentication',
          ...?additionalData,
        },
      ),
    );
  }

  /// Track authentication session end
  static void trackAuthSessionEnd({
    required String userId,
    required String reason, // 'logout', 'timeout', 'error', etc.
    Map<String, dynamic>? additionalData,
  }) {
    // Log session end
    LoggerService.info(
      'Sessão de autenticação encerrada',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_SESSION',
        userId: userId,
        additionalData: {
          'reason': reason,
          'action': 'session_end',
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track authentication security event
  static void trackAuthSecurityEvent({
    required String eventType,
    required String severity,
    required String screen,
    String? userId,
    String? email,
    Map<String, dynamic>? additionalData,
  }) {
    // Track as error if high severity
    if (severity == 'high' || severity == 'critical') {
      trackAuthError(
        errorMessage: 'Security event: $eventType',
        errorType: 'security_event',
        screen: screen,
        userId: userId,
        email: email,
        additionalData: {
          'event_type': eventType,
          'severity': severity,
          ...?additionalData,
        },
      );
    } else {
      // Track as user action for lower severity
      trackAuthUserAction(
        action: 'security_event',
        screen: screen,
        userId: userId,
        additionalData: {
          'event_type': eventType,
          'severity': severity,
          'email': email,
          ...?additionalData,
        },
      );
    }
  }

  /// Set authentication context
  static void setAuthContext({
    required String userId,
    required String email,
    String? userName,
    String? authProvider,
    Map<String, dynamic>? additionalData,
  }) {
    // Log context setting
    LoggerService.info(
      'Contexto de autenticação definido',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_CONTEXT',
        userId: userId,
        additionalData: {
          'email': email,
          'user_name': userName,
          'auth_provider': authProvider,
          'context_type': 'authentication',
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Clear authentication context
  static void clearAuthContext() {
    // Log context clearing
    LoggerService.info(
      'Contexto de autenticação limpo',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_CONTEXT',
        additionalData: {
          'context_type': 'logged_out',
          'timestamp': DateTime.now().toIso8601String(),
        },
      ),
    );
  }
}
