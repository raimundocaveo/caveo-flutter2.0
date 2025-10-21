import 'dart:developer' as developer;
import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart' as datadog;
import 'package:flutter/foundation.dart';

import '../../../core/domain/entities/logger.dart';
import '../../../core/domain/entities/logger_metadata.dart';
import 'logger_config.dart';

class DatadogLoggerImpl implements Logger {
  final LoggerConfig _config;
  final datadog.DatadogLogger? _datadogLogger;

  DatadogLoggerImpl({
    required LoggerConfig config,
    datadog.DatadogSdk? datadogSdk,
  }) : _config = config,
       _datadogLogger = datadogSdk?.logs?.createLogger(
         datadog.DatadogLoggerConfiguration(
           remoteLogThreshold: _convertToDatadogLogLevelStatic(
             config.logThreshold,
           ),
           remoteSampleRate: config.errorTrackingPercentage,
           service: 'caveo-flutter-app',
         ),
       );

  @override
  void info(String message, {LoggerMetadata? metadata}) {
    if (_config.suppressLogs || !_config.shouldLog(LogLevel.info)) return;

    final formattedMetadata = _formatMetadata(metadata);
    _logToConsole('INFO', message, formattedMetadata);
    _logToDatadog('info', message, formattedMetadata);
  }

  @override
  void error(String message, {Object? error, LoggerMetadata? metadata}) {
    if (_config.suppressLogs || !_config.shouldLog(LogLevel.error)) return;

    final formattedMetadata = _formatMetadata(metadata, error: error);
    _logToConsole('ERROR', message, formattedMetadata, error: error);
    _logToDatadog('error', message, formattedMetadata, error: error);
  }

  @override
  void warn(String message, {Object? error, LoggerMetadata? metadata}) {
    if (_config.suppressLogs || !_config.shouldLog(LogLevel.warning)) return;

    final formattedMetadata = _formatMetadata(metadata, error: error);
    _logToConsole('WARN', message, formattedMetadata, error: error);
    _logToDatadog('warn', message, formattedMetadata, error: error);
  }

  @override
  void debug(String message, {LoggerMetadata? metadata}) {
    if (_config.suppressLogs ||
        !_config.enableDebugLogs ||
        !_config.shouldLog(LogLevel.debug)) {
      return;
    }

    final formattedMetadata = _formatMetadata(metadata);
    _logToConsole('DEBUG', message, formattedMetadata);
    _logToDatadog('debug', message, formattedMetadata);
  }

  Map<String, dynamic>? _formatMetadata(
    LoggerMetadata? metadata, {
    Object? error,
  }) {
    if (metadata == null && error == null) return null;

    final result = <String, dynamic>{};

    if (metadata != null) {
      result.addAll(metadata.toMap());
    }

    if (error != null) {
      result['error'] = error is Error ? error.toString() : error.toString();
    }

    // Mask sensitive information following security guidelines
    return _maskSensitiveData(result);
  }

  Map<String, dynamic> _maskSensitiveData(Map<String, dynamic> data) {
    final maskedData = Map<String, dynamic>.from(data);

    // List of sensitive keys that should be masked
    const sensitiveKeys = [
      'token',
      'password',
      'secret',
      'key',
      'authorization',
      'auth',
      'credential',
      'jwt',
      'oauth',
      'api_key',
      'access_token',
      'refresh_token',
    ];

    for (final key in sensitiveKeys) {
      if (maskedData.containsKey(key)) {
        maskedData[key] = '[REDACTED]';
      }
    }

    // Recursively mask sensitive data in nested maps
    for (final entry in maskedData.entries) {
      if (entry.value is Map<String, dynamic>) {
        maskedData[entry.key] = _maskSensitiveData(
          entry.value as Map<String, dynamic>,
        );
      }
    }

    return maskedData;
  }

  void _logToConsole(
    String level,
    String message,
    Map<String, dynamic>? metadata, {
    Object? error,
  }) {
    if (kDebugMode) {
      developer.log(
        message,
        name: 'CaveoLogger',
        level: _getLogLevel(level),
        error: error,
        time: DateTime.now(),
      );

      if (metadata != null && metadata.isNotEmpty) {
        developer.log(
          'Metadata: $metadata',
          name: 'CaveoLogger',
          level: _getLogLevel(level),
        );
      }
    }
  }

  void _logToDatadog(
    String level,
    String message,
    Map<String, dynamic>? metadata, {
    Object? error,
  }) {
    try {
      if (_datadogLogger == null) return;

      // Add metadata as attributes if available
      if (metadata != null && metadata.isNotEmpty) {
        for (final entry in metadata.entries) {
          // Only add non-null values to avoid null safety issues
          if (entry.value != null) {
            _datadogLogger.addAttribute(entry.key, entry.value.toString());
          }
        }
      }

      // Add error as attribute if available
      if (error != null) {
        _datadogLogger.addAttribute('error', error.toString());
      }

      // Log based on level using the correct Datadog API
      switch (level.toLowerCase()) {
        case 'debug':
          _datadogLogger.debug(message);
          break;
        case 'info':
          _datadogLogger.info(message);
          break;
        case 'warn':
          _datadogLogger.warn(message);
          break;
        case 'error':
          _datadogLogger.error(message);
          break;
        default:
          _datadogLogger.info(message);
      }
    } on Exception catch (e) {
      // Fallback to console if Datadog logging fails
      developer.log(
        'Failed to log to Datadog: $e',
        name: 'CaveoLogger',
        level: 1000, // Severe level
      );
    }
  }

  int _getLogLevel(String level) {
    switch (level.toUpperCase()) {
      case 'DEBUG':
        return 500;
      case 'INFO':
        return 800;
      case 'WARN':
        return 900;
      case 'ERROR':
        return 1000;
      default:
        return 800;
    }
  }

  /// Converts our LogLevel enum to Datadog's LogLevel enum
  static datadog.LogLevel _convertToDatadogLogLevelStatic(
    LogLevel ourLogLevel,
  ) {
    switch (ourLogLevel) {
      case LogLevel.debug:
        return datadog.LogLevel.debug;
      case LogLevel.info:
        return datadog.LogLevel.info;
      case LogLevel.warning:
        return datadog.LogLevel.warning;
      case LogLevel.error:
        return datadog.LogLevel.error;
    }
  }
}
