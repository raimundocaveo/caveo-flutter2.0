import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart';

import '../../../core/domain/entities/logger.dart';
import '../../../core/domain/entities/logger_metadata.dart';
import '../session_replay/session_replay.dart';
import 'logger_config.dart';
import 'logger_factory.dart';

class LoggerService {
  static LoggerService? _instance;
  static Logger? _logger;

  LoggerService._();

  static LoggerService get instance {
    _instance ??= LoggerService._();
    return _instance!;
  }

  static void initialize({
    required LoggerConfig config,
    DatadogSdk? datadogSdk,
  }) {
    _logger = LoggerFactory.createLogger(
      config: config,
      datadogSdk: datadogSdk,
    );
  }

  static Logger get logger {
    if (_logger == null) {
      throw Exception(
        'Logger not initialized. Call LoggerService.initialize() first.',
      );
    }

    return _logger!;
  }

  static void info(String message, {LoggerMetadata? metadata}) {
    logger.info(message, metadata: metadata);
  }

  static void error(String message, {Object? error, LoggerMetadata? metadata}) {
    logger.error(message, error: error, metadata: metadata);

    _triggerSessionReplayForError(message, error, metadata);
  }

  static void warn(String message, {Object? error, LoggerMetadata? metadata}) {
    logger.warn(message, error: error, metadata: metadata);
  }

  static void debug(String message, {LoggerMetadata? metadata}) {
    logger.debug(message, metadata: metadata);
  }

  static void logApiRequest({
    required String endpoint,
    required String method,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? body,
    String? userId,
  }) {
    final metadata = LoggerMetadata(
      resource: 'API_REQUEST',
      userId: userId,
      request: {
        'endpoint': endpoint,
        'method': method,
        if (headers != null) 'headers': headers,
        if (body != null) 'body': body,
      },
    );

    info('API Request: $method $endpoint', metadata: metadata);
  }

  static void logApiResponse({
    required String endpoint,
    required String method,
    required int statusCode,
    Map<String, dynamic>? responseData,
    String? userId,
  }) {
    final metadata = LoggerMetadata(
      resource: 'API_RESPONSE',
      userId: userId,
      response: {
        'endpoint': endpoint,
        'method': method,
        'statusCode': statusCode,
        if (responseData != null) 'data': responseData,
      },
    );

    final level = statusCode >= 400 ? 'error' : 'info';

    if (level == 'error') {
      error(
        'API Response: $method $endpoint - Status: $statusCode',
        metadata: metadata,
      );
    } else {
      info(
        'API Response: $method $endpoint - Status: $statusCode',
        metadata: metadata,
      );
    }
  }

  static void logUserAction({
    required String action,
    String? screen,
    Map<String, dynamic>? additionalData,
    String? userId,
  }) {
    final metadata = LoggerMetadata(
      resource: 'USER_ACTION',
      userId: userId,
      additionalData: {
        'action': action,
        if (screen != null) 'screen': screen,
        ...?additionalData,
      },
    );

    info('User Action: $action', metadata: metadata);
  }

  static void logNavigation({
    required String from,
    required String to,
    String? userId,
  }) {
    final metadata = LoggerMetadata(
      resource: 'NAVIGATION',
      userId: userId,
      additionalData: {
        'from': from,
        'to': to,
      },
    );

    info('Navigation: $from -> $to', metadata: metadata);
  }

  static void _triggerSessionReplayForError(
    String message,
    Object? error,
    LoggerMetadata? metadata,
  ) {
    try {
      var errorType = 'unknown';

      if (metadata?.additionalData != null) {
        errorType = metadata!.additionalData!['action'] ?? 'unknown';
      } else if (message.toLowerCase().contains('erro')) {
        errorType = 'general_error';
      }

      String? screen;

      if (metadata?.additionalData != null) {
        screen = metadata!.additionalData!['screen'] as String?;
      }

      final request = metadata?.request;

      SessionReplayService.instance.handleError(
        errorType: errorType,
        errorMessage: message,
        error: error ?? message,
        userId: metadata?.userId,
        screen: screen,
        request: request,
        additionalData: metadata?.toMap(),
      );
    } on Error catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao trigger session replay para erro',
        error: e,
        metadata: LoggerMetadata(
          resource: 'LoggerService',
          additionalData: {'action': 'trigger_session_replay_for_error'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }
}
