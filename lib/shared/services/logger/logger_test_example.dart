import 'package:flutter_test/flutter_test.dart';

import 'logger.dart';

/// Example test file demonstrating how to test the logger system
/// This file shows various testing approaches for the logger

void main() {
  group('Logger Tests', () {
    setUp(() {
      // Initialize logger service with test configuration
      LoggerService.initialize(
        config: LoggerConfig.test(),
      );
    });

    tearDown(() {
      // Clean up after each test
    });

    test('should log info message', () {
      // Arrange
      const message = 'Test info message';

      // Act
      LoggerService.info(message);

      // Assert
      // In test mode, logs are suppressed, so we can't directly test output
      // In real tests, you would verify the logger was called correctly
    });

    test('should log error with metadata', () {
      // Arrange
      const message = 'Test error message';
      const error = 'Test exception';
      const metadata = LoggerMetadata(
        resource: 'TEST',
        additionalData: {'testId': '123'},
      );

      // Act
      LoggerService.error(message, error: Exception(error), metadata: metadata);

      // Assert
      // Verify the error was logged with correct metadata
    });

    test('should mask sensitive data in metadata', () {
      // Arrange
      const metadata = LoggerMetadata(
        resource: 'TEST',
        additionalData: {
          'token': 'secret123',
          'password': 'mypassword',
          'normalData': 'safe_data',
        },
      );

      // Act
      LoggerService.info('Test message', metadata: metadata);

      // Assert
      // Verify that sensitive data was masked
      // In a real implementation, you would check the actual log output
    });

    test('should log API request correctly', () {
      // Arrange
      const endpoint = '/api/test';
      const method = 'POST';
      const userId = 'user123';

      // Act
      LoggerService.logApiRequest(
        endpoint: endpoint,
        method: method,
        userId: userId,
      );

      // Assert
      // Verify API request was logged with correct metadata
    });

    test('should log user action correctly', () {
      // Arrange
      const action = 'button_click';
      const screen = 'test_screen';
      const userId = 'user123';

      // Act
      LoggerService.logUserAction(
        action: action,
        screen: screen,
        userId: userId,
      );

      // Assert
      // Verify user action was logged correctly
    });
  });
}

/// Mock logger implementation for testing
class MockLogger implements Logger {
  final List<LogEntry> logs = [];

  @override
  void info(String message, {LoggerMetadata? metadata}) {
    logs.add(LogEntry('INFO', message, metadata));
  }

  @override
  void error(String message, {Object? error, LoggerMetadata? metadata}) {
    logs.add(LogEntry('ERROR', message, metadata, error: error));
  }

  @override
  void warn(String message, {Object? error, LoggerMetadata? metadata}) {
    logs.add(LogEntry('WARN', message, metadata, error: error));
  }

  @override
  void debug(String message, {LoggerMetadata? metadata}) {
    logs.add(LogEntry('DEBUG', message, metadata));
  }

  /// Helper method to verify if a specific log was recorded
  bool hasLog(String level, String message) {
    return logs.any((log) => log.level == level && log.message == message);
  }

  /// Helper method to get all logs of a specific level
  List<LogEntry> getLogsByLevel(String level) {
    return logs.where((log) => log.level == level).toList();
  }

  /// Clear all logs
  void clear() {
    logs.clear();
  }
}

/// Data class to represent a log entry for testing
class LogEntry {
  final String level;
  final String message;
  final LoggerMetadata? metadata;
  final Object? error;

  LogEntry(this.level, this.message, this.metadata, {this.error});

  @override
  String toString() {
    return 'LogEntry(level: $level, message: $message, metadata: $metadata, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LogEntry &&
        other.level == level &&
        other.message == message &&
        other.metadata == metadata &&
        other.error == error;
  }

  @override
  int get hashCode {
    return level.hashCode ^
        message.hashCode ^
        metadata.hashCode ^
        error.hashCode;
  }
}

/// Example of how to test a class that uses the logger
class TestService {
  final Logger _logger = LoggerService.logger;

  void performAction(String action) {
    _logger.info('Performing action: $action',
        metadata: LoggerMetadata(
          resource: 'TEST_SERVICE',
          additionalData: {'action': action},
        ));
  }

  void handleError(Object error) {
    _logger.error('Error occurred',
        error: error,
        metadata: const LoggerMetadata(
          resource: 'TEST_SERVICE',
        ));
  }
}

/// Test for a service that uses the logger
void testServiceWithLogger() {
  group('TestService Logger Integration', () {
    late TestService testService;

    setUp(() {
      testService = TestService();
    });

    test('should log action correctly', () {
      // Arrange
      const action = 'test_action';

      // Act
      testService.performAction(action);

      // Assert
      // In a real test, you would verify the logger was called
      // with the correct parameters
    });

    test('should log error correctly', () {
      // Arrange
      final error = Exception('Test error');

      // Act
      testService.handleError(error);

      // Assert
      // Verify error was logged correctly
    });
  });
}
