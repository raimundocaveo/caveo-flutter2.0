# Logger System

A comprehensive logging system for the Caveo Flutter application following Clean Architecture principles and security guidelines.

## Overview

This logger system provides:
- **Clean Architecture**: Separation of concerns with interfaces and implementations
- **Security**: Automatic masking of sensitive information (tokens, passwords, etc.)
- **Multiple Backends**: Console logging for development, Datadog for production
- **Structured Logging**: Rich metadata support for better debugging and monitoring
- **Environment-aware**: Different configurations for development, production, and testing

## Architecture

```
core/domain/entities/
├── logger.dart              # Abstract Logger interface
└── logger_metadata.dart     # LoggerMetadata model

shared/services/logger/
├── datadog_logger_impl.dart # Datadog implementation
├── console_logger_impl.dart # Console implementation
├── logger_config.dart       # Configuration management
├── logger_factory.dart      # Factory for creating loggers
├── logger_service.dart      # Service with static methods
├── environment_config.dart  # Environment-based configuration
└── logger.dart             # Barrel file for exports
```

## Quick Start

### 1. Basic Usage

```dart
import 'package:caveo/shared/services/logger/logger.dart';

// Simple logging
LoggerService.info('User logged in successfully');
LoggerService.error('API request failed', error: Exception('Network error'));
LoggerService.warn('Deprecated API endpoint used');
LoggerService.debug('Processing user data');
```

### 2. Structured Logging with Metadata

```dart
// Log with structured metadata
LoggerService.info(
  'User action completed',
  metadata: LoggerMetadata(
    resource: 'USER_ACTION',
    userId: 'user123',
    additionalData: {
      'action': 'profile_update',
      'screen': 'profile_edit',
      'timestamp': DateTime.now().toIso8601String(),
    },
  ),
);
```

### 3. API Request/Response Logging

```dart
// Log API requests
LoggerService.logApiRequest(
  endpoint: '/api/users/profile',
  method: 'POST',
  headers: {'Authorization': 'Bearer [REDACTED]'},
  body: {'name': 'John Doe'},
  userId: 'user123',
);

// Log API responses
LoggerService.logApiResponse(
  endpoint: '/api/users/profile',
  method: 'POST',
  statusCode: 200,
  responseData: {'id': 'user123', 'name': 'John Doe'},
  userId: 'user123',
);
```

### 4. User Action Logging

```dart
// Log user actions
LoggerService.logUserAction(
  action: 'button_click',
  screen: 'home_screen',
  additionalData: {'button_id': 'login_button'},
  userId: 'user123',
);
```

### 5. Navigation Logging

```dart
// Log navigation events
LoggerService.logNavigation(
  from: 'login_screen',
  to: 'home_screen',
  userId: 'user123',
);
```

## Configuration

### Environment-based Configuration

The logger automatically configures itself based on the environment:

- **Development**: All logging enabled (console + Datadog)
- **Production**: Only Datadog logging enabled
- **Testing**: All logging disabled

### Custom Configuration

```dart
// Create custom configuration
final config = LoggerConfig(
  suppressLogs: false,
  enableDebugLogs: true,
  enableConsoleLogs: true,
  enableDatadogLogs: true,
);

// Initialize with custom config
LoggerService.initialize(
  config: config,
  datadogSdk: DatadogSdk.instance,
);
```

## Security Features

### Automatic Sensitive Data Masking

The logger automatically masks sensitive information:

```dart
// These will be masked in logs
LoggerService.info('API call', metadata: LoggerMetadata(
  resource: 'API',
  additionalData: {
    'token': 'secret123',           // → '[REDACTED]'
    'password': 'mypassword',       // → '[REDACTED]'
    'api_key': 'key123',           // → '[REDACTED]'
    'authorization': 'Bearer xyz', // → '[REDACTED]'
  },
));
```

### Sensitive Keys Automatically Masked

- `token`, `password`, `secret`, `key`
- `authorization`, `auth`, `credential`
- `jwt`, `oauth`, `api_key`
- `access_token`, `refresh_token`

## Integration Examples

### In a Controller/ViewModel

```dart
class LoginController extends ChangeNotifier {
  final Logger _logger = LoggerService.logger;

  Future<void> login(String email, String password) async {
    try {
      _logger.info('Login attempt started', metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        additionalData: {'email': email},
      ));

      final result = await _authService.login(email, password);
      
      if (result.success) {
        _logger.info('Login successful', metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          additionalData: {'email': email, 'userId': result.userId},
        ));
      } else {
        _logger.warn('Login failed', metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          additionalData: {'email': email, 'reason': result.error},
        ));
      }
    } catch (e) {
      _logger.error('Login exception', error: e, metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        additionalData: {'email': email},
      ));
    }
  }
}
```

### In a Repository

```dart
class UserRepository {
  final Logger _logger = LoggerService.logger;

  Future<User> getUser(String userId) async {
    _logger.debug('Fetching user data', metadata: LoggerMetadata(
      resource: 'DATA_ACCESS',
      userId: userId,
    ));

    try {
      final user = await _apiClient.getUser(userId);
      
      _logger.info('User data fetched successfully', metadata: LoggerMetadata(
        resource: 'DATA_ACCESS',
        userId: userId,
      ));
      
      return user;
    } catch (e) {
      _logger.error('Failed to fetch user data', error: e, metadata: LoggerMetadata(
        resource: 'DATA_ACCESS',
        userId: userId,
      ));
      rethrow;
    }
  }
}
```

## Testing

### Mock Logger for Tests

```dart
class MockLogger implements Logger {
  final List<String> logs = [];
  
  @override
  void info(String message, {LoggerMetadata? metadata}) {
    logs.add('INFO: $message');
  }
  
  @override
  void error(String message, {Object? error, LoggerMetadata? metadata}) {
    logs.add('ERROR: $message');
  }
  
  @override
  void warn(String message, {Object? error, LoggerMetadata? metadata}) {
    logs.add('WARN: $message');
  }
  
  @override
  void debug(String message, {LoggerMetadata? metadata}) {
    logs.add('DEBUG: $message');
  }
}
```

### Test Configuration

```dart
// In your test setup
LoggerService.initialize(
  config: LoggerConfig.test(), // Disables all logging
);
```

## Best Practices

1. **Use Structured Logging**: Always provide meaningful metadata
2. **Log at Appropriate Levels**: 
   - `debug`: Detailed information for debugging
   - `info`: General information about app flow
   - `warn`: Warning messages for potential issues
   - `error`: Error conditions that need attention

3. **Include Context**: Always include relevant context like userId, screen, action
4. **Don't Log Sensitive Data**: The system masks it, but avoid logging sensitive data
5. **Use Consistent Resource Names**: Use consistent resource names for better filtering
6. **Log Important Business Events**: Track user actions, API calls, errors

## Troubleshooting

### Logger Not Working

1. Ensure `LoggerService.initialize()` is called in `main.dart`
2. Check that Datadog SDK is properly configured
3. Verify environment configuration

### Datadog Logs Not Appearing

1. Check Datadog configuration in `main.dart`
2. Verify Datadog client token and environment
3. Check network connectivity
4. Review Datadog dashboard for log ingestion

### Console Logs Not Showing

1. Ensure running in debug mode (`kDebugMode = true`)
2. Check that `enableConsoleLogs` is true in configuration
3. Verify console output in your IDE

## Migration Guide

If migrating from an existing logging system:

1. Replace direct logging calls with `LoggerService` methods
2. Convert existing log data to `LoggerMetadata` format
3. Update test mocks to use the new interface
4. Configure environment-specific settings

## Contributing

When adding new logging features:

1. Follow Clean Architecture principles
2. Add comprehensive tests
3. Update documentation
4. Ensure security guidelines are followed
5. Add examples for new features
