import '../../../../shared/services/logger/logger.dart';

/// Service for tracking authentication events and user behavior
/// Provides comprehensive analytics for authentication flows
class AuthTrackingService {
  static final AuthTrackingService _instance = AuthTrackingService._internal();
  factory AuthTrackingService() => _instance;
  AuthTrackingService._internal();

  /// Track login attempt with detailed analytics
  static void trackLoginAttempt({
    required String email,
    required String authProvider,
    required String screen,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'login_attempt',
      screen: screen,
      additionalData: {
        'email': email,
        'authProvider': authProvider,
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Track successful login with user details
  static void trackLoginSuccess({
    required String userId,
    required String email,
    required String authProvider,
    required String screen,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'login_success',
      screen: screen,
      userId: userId,
      additionalData: {
        'email': email,
        'authProvider': authProvider,
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Track login failure with error details
  static void trackLoginFailure({
    required String email,
    required String authProvider,
    required String screen,
    required String errorType,
    String? errorMessage,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'login_failure',
      screen: screen,
      additionalData: {
        'email': email,
        'authProvider': authProvider,
        'errorType': errorType,
        'errorMessage': errorMessage,
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Track logout event
  static void trackLogout({
    String? userId,
    required String screen,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'logout',
      screen: screen,
      userId: userId,
      additionalData: {
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Track password change attempt
  static void trackPasswordChangeAttempt({
    required String email,
    required String method, // 'otp' or 'session'
    required String screen,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'password_change_attempt',
      screen: screen,
      additionalData: {
        'email': email,
        'method': method,
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Track successful password change
  static void trackPasswordChangeSuccess({
    required String userId,
    required String email,
    required String method,
    required String screen,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'password_change_success',
      screen: screen,
      userId: userId,
      additionalData: {
        'email': email,
        'method': method,
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Track password reset request
  static void trackPasswordResetRequest({
    required String email,
    required String screen,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'password_reset_request',
      screen: screen,
      additionalData: {
        'email': email,
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Track successful password reset
  static void trackPasswordResetSuccess({
    required String email,
    required String screen,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'password_reset_success',
      screen: screen,
      additionalData: {
        'email': email,
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Track authentication error
  static void trackAuthError({
    required String errorType,
    required String screen,
    String? userId,
    String? email,
    String? errorMessage,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.error(
      'Authentication error occurred',
      error: Exception(errorMessage ?? 'Unknown authentication error'),
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_ERROR',
        userId: userId,
        additionalData: {
          'errorType': errorType,
          'screen': screen,
          'email': email,
          'errorMessage': errorMessage,
          'timestamp': DateTime.now().toIso8601String(),
          'sessionId': _generateSessionId(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track session validation
  static void trackSessionValidation({
    required String userId,
    required bool isValid,
    String? errorMessage,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.debug(
      'Session validation result',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_SESSION',
        userId: userId,
        additionalData: {
          'isValid': isValid,
          'errorMessage': errorMessage,
          'timestamp': DateTime.now().toIso8601String(),
          'sessionId': _generateSessionId(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track token refresh
  static void trackTokenRefresh({
    required String userId,
    required bool success,
    String? errorMessage,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.debug(
      'Token refresh attempt',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION_TOKEN',
        userId: userId,
        additionalData: {
          'success': success,
          'errorMessage': errorMessage,
          'timestamp': DateTime.now().toIso8601String(),
          'sessionId': _generateSessionId(),
          ...?additionalData,
        },
      ),
    );
  }

  /// Track user registration (if applicable)
  static void trackUserRegistration({
    required String email,
    required String screen,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'user_registration',
      screen: screen,
      additionalData: {
        'email': email,
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Track biometric authentication attempt
  static void trackBiometricAuthAttempt({
    required String userId,
    required String biometricType, // 'fingerprint', 'face', etc.
    required String screen,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'biometric_auth_attempt',
      screen: screen,
      userId: userId,
      additionalData: {
        'biometricType': biometricType,
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Track biometric authentication success
  static void trackBiometricAuthSuccess({
    required String userId,
    required String biometricType,
    required String screen,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'biometric_auth_success',
      screen: screen,
      userId: userId,
      additionalData: {
        'biometricType': biometricType,
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Track biometric authentication failure
  static void trackBiometricAuthFailure({
    required String userId,
    required String biometricType,
    required String screen,
    String? errorMessage,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'biometric_auth_failure',
      screen: screen,
      userId: userId,
      additionalData: {
        'biometricType': biometricType,
        'errorMessage': errorMessage,
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Track security events (suspicious activity, etc.)
  static void trackSecurityEvent({
    required String eventType,
    required String severity, // 'low', 'medium', 'high', 'critical'
    String? userId,
    String? email,
    required String screen,
    String? description,
    Map<String, dynamic>? additionalData,
  }) {
    LoggerService.logUserAction(
      action: 'security_event',
      screen: screen,
      userId: userId,
      additionalData: {
        'eventType': eventType,
        'severity': severity,
        'email': email,
        'description': description,
        'timestamp': DateTime.now().toIso8601String(),
        'sessionId': _generateSessionId(),
        ...?additionalData,
      },
    );
  }

  /// Generate a unique session ID for tracking
  static String _generateSessionId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}
