import 'logger.dart';

/// Example usage of the logger service
/// This file demonstrates how to use the logger throughout the application
class LoggerUsageExample {
  /// Example of logging user authentication
  static void logUserLogin(String userId, String email) {
    LoggerService.info(
      'User logged in successfully',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        userId: userId,
        additionalData: {
          'email': email,
          'loginMethod': 'email_password',
        },
      ),
    );
  }

  /// Example of logging API errors
  static void logApiError(String endpoint, int statusCode, String errorMessage) {
    LoggerService.error(
      'API request failed',
      error: Exception(errorMessage),
      metadata: LoggerMetadata(
        resource: 'API_ERROR',
        request: {
          'endpoint': endpoint,
          'statusCode': statusCode,
        },
      ),
    );
  }

  /// Example of logging user actions
  static void logUserAction(String action, String screen, String userId) {
    LoggerService.logUserAction(
      action: action,
      screen: screen,
      userId: userId,
    );
  }

  /// Example of logging navigation
  static void logNavigation(String from, String to, String userId) {
    LoggerService.logNavigation(
      from: from,
      to: to,
      userId: userId,
    );
  }

  /// Example of logging debug information
  static void logDebugInfo(String component, Map<String, dynamic> data) {
    LoggerService.debug(
      'Debug information for $component',
      metadata: LoggerMetadata(
        resource: 'DEBUG',
        additionalData: data,
      ),
    );
  }

  /// Example of logging business logic events
  static void logBusinessEvent(String event, Map<String, dynamic> data, String userId) {
    LoggerService.info(
      'Business event: $event',
      metadata: LoggerMetadata(
        resource: 'BUSINESS_EVENT',
        userId: userId,
        additionalData: data,
      ),
    );
  }
}
