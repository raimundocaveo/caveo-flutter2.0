import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

import '../../../core/domain/entities/logger.dart';
import '../../../core/domain/entities/logger_metadata.dart';
import 'logger_config.dart';

/// Console-only implementation of the Logger interface
/// Useful for development and testing environments
class ConsoleLoggerImpl implements Logger {
  final LoggerConfig _config;

  ConsoleLoggerImpl({required LoggerConfig config}) : _config = config;

  @override
  void info(String message, {LoggerMetadata? metadata}) {
    if (_config.suppressLogs) return;

    _log('INFO', message, metadata);
  }

  @override
  void error(String message, {Object? error, LoggerMetadata? metadata}) {
    if (_config.suppressLogs) return;

    _log('ERROR', message, metadata, error: error);
  }

  @override
  void warn(String message, {Object? error, LoggerMetadata? metadata}) {
    if (_config.suppressLogs) return;

    _log('WARN', message, metadata, error: error);
  }

  @override
  void debug(String message, {LoggerMetadata? metadata}) {
    if (_config.suppressLogs || !_config.enableDebugLogs) return;

    _log('DEBUG', message, metadata);
  }

  /// Internal logging method
  void _log(String level, String message, LoggerMetadata? metadata, {Object? error}) {
    if (kDebugMode && _config.enableConsoleLogs) {
      developer.log(
        message,
        name: 'CaveoLogger',
        level: _getLogLevel(level),
        error: error,
        time: DateTime.now(),
      );
      
      if (metadata != null) {
        final maskedMetadata = _maskSensitiveData(metadata.toMap());
        developer.log(
          'Metadata: $maskedMetadata',
          name: 'CaveoLogger',
          level: _getLogLevel(level),
        );
      }
    }
  }

  /// Masks sensitive information in metadata
  Map<String, dynamic> _maskSensitiveData(Map<String, dynamic> data) {
    final maskedData = Map<String, dynamic>.from(data);
    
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

    return maskedData;
  }

  /// Converts string level to developer log level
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
}
