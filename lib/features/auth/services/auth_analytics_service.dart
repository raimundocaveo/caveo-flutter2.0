import '../../../../shared/services/logger/logger.dart';

/// Service for authentication analytics and metrics
/// Provides insights into authentication patterns and performance
class AuthAnalyticsService {
  static final AuthAnalyticsService _instance =
      AuthAnalyticsService._internal();
  factory AuthAnalyticsService() => _instance;
  AuthAnalyticsService._internal();

  /// Track authentication performance metrics
  static void trackAuthPerformance({
    required String operation, // 'login', 'logout', 'password_change', etc.
    required Duration duration,
    required bool success,
    String? userId,
    String? email,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.info(
      'Métrica de performance de autenticação',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ANALYTICS',
        userId: userId,
        additionalData: {
          'operation': operation,
          'duration_ms': duration.inMilliseconds,
          'success': success,
          'email': email,
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track authentication method usage
  static void trackAuthMethodUsage({
    required String method, // 'cognito', 'legacy', 'biometric', etc.
    required String operation,
    required bool success,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.info(
      'Uso do método de autenticação',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ANALYTICS',
        userId: userId,
        additionalData: {
          'method': method,
          'operation': operation,
          'success': success,
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track user authentication patterns
  static void trackUserAuthPattern({
    required String userId,
    required String pattern, // 'frequent_login', 'unusual_location', etc.
    required String severity, // 'low', 'medium', 'high'
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.info(
      'Padrão de autenticação do usuário detectado',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ANALYTICS',
        userId: userId,
        additionalData: {
          'pattern': pattern,
          'severity': severity,
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track authentication conversion funnel
  static void trackAuthFunnelStep({
    required String
        step, // 'login_started', 'credentials_entered', 'auth_success', etc.
    required String screen,
    String? userId,
    String? email,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.info(
      'Etapa do funil de autenticação',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ANALYTICS',
        userId: userId,
        additionalData: {
          'step': step,
          'screen': screen,
          'email': email,
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track authentication errors by category
  static void trackAuthErrorCategory({
    required String
        category, // 'network', 'credentials', 'server', 'validation', etc.
    required String errorType,
    required String screen,
    String? userId,
    String? email,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.warn(
      'Erro de autenticação por categoria',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ANALYTICS',
        userId: userId,
        additionalData: {
          'category': category,
          'errorType': errorType,
          'screen': screen,
          'email': email,
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track session duration and activity
  static void trackSessionActivity({
    required String userId,
    required String
        activity, // 'session_start', 'session_end', 'session_timeout', etc.
    Duration? sessionDuration,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.info(
      'Atividade da sessão rastreada',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ANALYTICS',
        userId: userId,
        additionalData: {
          'activity': activity,
          'sessionDuration_ms': sessionDuration?.inMilliseconds,
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track authentication feature usage
  static void trackAuthFeatureUsage({
    required String
        feature, // 'remember_me', 'biometric', 'password_reset', etc.
    required String action, // 'enabled', 'disabled', 'used', etc.
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.info(
      'Uso de funcionalidade de autenticação',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ANALYTICS',
        userId: userId,
        additionalData: {
          'feature': feature,
          'action': action,
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track authentication security events
  static void trackAuthSecurityEvent({
    required String
        event, // 'multiple_failed_attempts', 'suspicious_activity', etc.
    required String severity, // 'low', 'medium', 'high', 'critical'
    String? userId,
    String? email,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.warn(
      'Evento de segurança de autenticação',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ANALYTICS',
        userId: userId,
        additionalData: {
          'event': event,
          'severity': severity,
          'email': email,
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track authentication A/B testing metrics
  static void trackAuthABTest({
    required String testName,
    required String variant, // 'control', 'treatment', etc.
    required String event, // 'exposure', 'conversion', 'completion', etc.
    String? userId,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.info(
      'Evento de teste A/B de autenticação',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ANALYTICS',
        userId: userId,
        additionalData: {
          'testName': testName,
          'variant': variant,
          'event': event,
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track authentication user journey
  static void trackAuthUserJourney({
    required String
        journeyStep, // 'onboarding_start', 'first_login', 'password_setup', etc.
    required String screen,
    String? userId,
    String? email,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.info(
      'Etapa da jornada do usuário de autenticação',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ANALYTICS',
        userId: userId,
        additionalData: {
          'journeyStep': journeyStep,
          'screen': screen,
          'email': email,
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track authentication device information
  static void trackAuthDeviceInfo({
    required String userId,
    required String deviceType, // 'mobile', 'tablet', 'desktop'
    required String platform, // 'ios', 'android', 'web'
    String? deviceId,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.info(
      'Informações do dispositivo de autenticação',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ANALYTICS',
        userId: userId,
        additionalData: {
          'deviceType': deviceType,
          'platform': platform,
          'deviceId': deviceId,
          'timestamp': DateTime.now().toIso8601String(),
          ...?additionalData,
        },
      ),
    );
  }
}
