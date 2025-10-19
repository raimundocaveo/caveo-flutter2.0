import '../../../../shared/services/logger/logger.dart';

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

  static void trackAuthMethodUsage({
    required String method,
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

  static void trackUserAuthPattern({
    required String userId,
    required String pattern,
    required String severity,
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

  static void trackAuthFunnelStep({
    required String step,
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

  static void trackAuthErrorCategory({
    required String category,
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

  static void trackSessionActivity({
    required String userId,
    required String activity,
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

  static void trackAuthFeatureUsage({
    required String feature,
    required String action,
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

  static void trackAuthSecurityEvent({
    required String event,
    required String severity,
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

  static void trackAuthABTest({
    required String testName,
    required String variant,
    required String event,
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

  static void trackAuthUserJourney({
    required String journeyStep,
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

  static void trackAuthDeviceInfo({
    required String userId,
    required String deviceType,
    required String platform,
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
