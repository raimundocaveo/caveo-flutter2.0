# Authentication Logging and Tracking

This document describes the comprehensive logging and tracking system implemented for the authentication module of the Caveo Flutter application.

## Overview

The authentication logging system provides:
- **Comprehensive Event Tracking**: All authentication events are logged with structured metadata
- **Security Monitoring**: Suspicious activities and security events are tracked
- **Performance Analytics**: Authentication performance metrics are collected
- **User Behavior Analysis**: User journey and interaction patterns are tracked
- **Error Monitoring**: Detailed error logging for debugging and monitoring

## Architecture

### Core Components

1. **AuthRepositoryImpl**: Main authentication logic with detailed logging
2. **ViewModels**: User interface interactions with action tracking
3. **AuthStorageImpl**: Storage operations with comprehensive logging
4. **AuthTrackingService**: Dedicated service for authentication event tracking
5. **AuthAnalyticsService**: Analytics and metrics collection

### Logging Levels

- **DEBUG**: Detailed technical information for development
- **INFO**: General information about authentication flow
- **WARN**: Warning messages for potential issues
- **ERROR**: Error conditions that need attention

## Logged Events

### Authentication Flow Events

#### Login Process
```dart
// Login attempt started
LoggerService.info('Login attempt started', metadata: LoggerMetadata(
  resource: 'AUTHENTICATION',
  additionalData: {
    'email': credentials.email,
    'authProvider': 'cognito', // or 'legacy'
  },
));

// Authentication provider selected
LoggerService.debug('Authentication provider selected', metadata: LoggerMetadata(
  resource: 'AUTHENTICATION',
  additionalData: {
    'provider': 'cognito',
    'useCognitoAuth': true,
  },
));

// Login successful
LoggerService.info('Login completed successfully', metadata: LoggerMetadata(
  resource: 'AUTHENTICATION',
  userId: userId,
  additionalData: {
    'email': email,
    'userName': name,
  },
));
```

#### Logout Process
```dart
// Logout attempt
LoggerService.info('Logout attempt started', metadata: LoggerMetadata(
  resource: 'AUTHENTICATION',
  additionalData: {
    'action': 'logout',
  },
));

// Logout successful
LoggerService.info('Logout completed successfully', metadata: LoggerMetadata(
  resource: 'AUTHENTICATION',
  additionalData: {
    'action': 'logout',
    'result_status': 'success',
  },
));
```

#### Password Management
```dart
// Password recovery request
LoggerService.info('Password recovery attempt started', metadata: LoggerMetadata(
  resource: 'AUTHENTICATION',
  additionalData: {
    'action': 'password_recovery',
    'email': email,
  },
));

// Password change attempt
LoggerService.logUserAction(
  action: 'password_update_attempt',
  screen: 'change_password_screen',
  additionalData: {
    'email': email,
    'method': 'otp', // or 'session'
  },
);
```

### User Action Tracking

#### Login Actions
```dart
// User action tracking
LoggerService.logUserAction(
  action: 'login_attempt',
  screen: 'login_screen',
  additionalData: {
    'email': email,
    'hasPassword': password.isNotEmpty,
  },
);

LoggerService.logUserAction(
  action: 'login_success',
  screen: 'login_screen',
  userId: userId,
  additionalData: {
    'email': email,
    'userName': name,
  },
);
```

#### Navigation Tracking
```dart
// Navigation between screens
LoggerService.logNavigation(
  from: 'login_screen',
  to: 'home_screen',
  userId: userId,
);
```

### Error Tracking

#### Authentication Errors
```dart
// Invalid credentials
LoggerService.warn('Invalid credentials provided', metadata: LoggerMetadata(
  resource: 'AUTHENTICATION',
  additionalData: {
    'email': email,
    'provider': 'cognito',
    'errorType': 'InvalidCredentials',
  },
));

// Password change required
LoggerService.warn('Password change required', metadata: LoggerMetadata(
  resource: 'AUTHENTICATION',
  additionalData: {
    'email': email,
    'provider': 'cognito',
    'errorType': 'ChangePasswordRequired',
  },
));
```

#### Storage Errors
```dart
// Storage operation failures
LoggerService.error('Failed to save user to storage', error: error, metadata: LoggerMetadata(
  resource: 'AUTHENTICATION',
  userId: userId,
  additionalData: {
    'email': email,
  },
));
```

### Security Events

#### Suspicious Activity
```dart
// Multiple failed login attempts
AuthTrackingService.trackSecurityEvent(
  eventType: 'multiple_failed_attempts',
  severity: 'high',
  userId: userId,
  email: email,
  screen: 'login_screen',
  description: 'User attempted login 5 times in 10 minutes',
);
```

#### Biometric Authentication
```dart
// Biometric authentication attempt
AuthTrackingService.trackBiometricAuthAttempt(
  userId: userId,
  biometricType: 'fingerprint',
  screen: 'login_screen',
);

// Biometric authentication success
AuthTrackingService.trackBiometricAuthSuccess(
  userId: userId,
  biometricType: 'fingerprint',
  screen: 'login_screen',
);
```

### Performance Metrics

#### Authentication Performance
```dart
// Track authentication performance
AuthAnalyticsService.trackAuthPerformance(
  operation: 'login',
  duration: Duration(milliseconds: 1500),
  success: true,
  userId: userId,
  email: email,
);
```

#### Session Activity
```dart
// Track session duration
AuthAnalyticsService.trackSessionActivity(
  userId: userId,
  activity: 'session_start',
  sessionDuration: Duration(hours: 2),
);
```

## Metadata Structure

### LoggerMetadata Fields

- **resource**: The component or feature being logged (e.g., 'AUTHENTICATION', 'AUTHENTICATION_STORAGE')
- **userId**: User identifier when available
- **request**: Request data for API calls
- **response**: Response data for API calls
- **additionalData**: Custom metadata specific to the event

### Common Additional Data Fields

- **email**: User email address
- **authProvider**: Authentication provider ('cognito', 'legacy')
- **screen**: Current screen or UI component
- **action**: Specific action being performed
- **method**: Authentication method ('otp', 'session', 'biometric')
- **errorType**: Type of error that occurred
- **timestamp**: ISO 8601 timestamp
- **sessionId**: Unique session identifier

## Security Considerations

### Sensitive Data Masking

The logging system automatically masks sensitive information:

```dart
// These fields are automatically masked in logs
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
```

### Example of Masked Data
```dart
// Input data
final metadata = LoggerMetadata(
  additionalData: {
    'email': 'user@example.com',
    'password': 'secret123',        // → '[REDACTED]'
    'token': 'jwt_token_here',      // → '[REDACTED]'
    'normalData': 'safe_data',      // → 'safe_data'
  },
);
```

## Usage Examples

### Basic Authentication Logging

```dart
// In your authentication service
class AuthService {
  Future<LoginResult> login(String email, String password) async {
    // Log login attempt
    LoggerService.info('Login attempt', metadata: LoggerMetadata(
      resource: 'AUTHENTICATION',
      additionalData: {'email': email},
    ));

    try {
      final result = await _performLogin(email, password);
      
      // Log success
      LoggerService.info('Login successful', metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        userId: result.userId,
        additionalData: {'email': email},
      ));
      
      return result;
    } catch (e) {
      // Log error
      LoggerService.error('Login failed', error: e, metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        additionalData: {'email': email},
      ));
      rethrow;
    }
  }
}
```

### User Action Tracking

```dart
// Track user interactions
class LoginScreen extends StatelessWidget {
  void _onLoginPressed() {
    // Track button press
    LoggerService.logUserAction(
      action: 'login_button_pressed',
      screen: 'login_screen',
      additionalData: {
        'email': emailController.text,
      },
    );
    
    // Perform login logic
    _performLogin();
  }
}
```

### Performance Tracking

```dart
// Track performance metrics
class AuthRepository {
  Future<AuthResult> authenticate(Credentials credentials) async {
    final stopwatch = Stopwatch()..start();
    
    try {
      final result = await _performAuth(credentials);
      
      // Track performance
      AuthAnalyticsService.trackAuthPerformance(
        operation: 'login',
        duration: stopwatch.elapsed,
        success: true,
        userId: result.userId,
        email: credentials.email,
      );
      
      return result;
    } catch (e) {
      // Track failed performance
      AuthAnalyticsService.trackAuthPerformance(
        operation: 'login',
        duration: stopwatch.elapsed,
        success: false,
        email: credentials.email,
      );
      rethrow;
    }
  }
}
```

## Monitoring and Alerting

### Key Metrics to Monitor

1. **Login Success Rate**: Percentage of successful logins
2. **Authentication Performance**: Average login time
3. **Error Rates**: Frequency of different error types
4. **Security Events**: Suspicious activity patterns
5. **User Journey**: Conversion rates through authentication flow

### Recommended Alerts

1. **High Error Rate**: Alert when authentication errors exceed threshold
2. **Security Events**: Immediate alert for high-severity security events
3. **Performance Degradation**: Alert when authentication takes too long
4. **Failed Login Spikes**: Alert for potential brute force attacks

## Testing

### Mock Logger for Tests

```dart
class MockAuthLogger {
  final List<LogEntry> logs = [];
  
  void info(String message, {LoggerMetadata? metadata}) {
    logs.add(LogEntry('INFO', message, metadata));
  }
  
  void error(String message, {Object? error, LoggerMetadata? metadata}) {
    logs.add(LogEntry('ERROR', message, metadata, error: error));
  }
  
  // Verify specific log was recorded
  bool hasLog(String level, String message) {
    return logs.any((log) => log.level == level && log.message == message);
  }
}
```

### Test Examples

```dart
void main() {
  group('Authentication Logging Tests', () {
    test('should log login attempt', () {
      // Arrange
      final authService = AuthService();
      
      // Act
      authService.login('test@example.com', 'password');
      
      // Assert
      expect(mockLogger.hasLog('INFO', 'Login attempt started'), isTrue);
    });
  });
}
```

## Best Practices

1. **Always Include Context**: Provide relevant context in log metadata
2. **Use Appropriate Log Levels**: Choose the right level for each message
3. **Include User Information**: Add userId when available for better tracking
4. **Track Performance**: Monitor authentication performance metrics
5. **Security First**: Never log sensitive information
6. **Consistent Naming**: Use consistent resource and action names
7. **Error Details**: Include sufficient error details for debugging
8. **User Journey**: Track complete user authentication journey

## Troubleshooting

### Common Issues

1. **Missing Logs**: Check logger initialization in main.dart
2. **Sensitive Data**: Verify masking is working correctly
3. **Performance Impact**: Monitor logging performance overhead
4. **Storage Issues**: Check Datadog configuration and connectivity

### Debug Commands

```dart
// Enable debug logging
LoggerService.debug('Debug information', metadata: LoggerMetadata(
  resource: 'DEBUG',
  additionalData: {'key': 'value'},
));

// Check logger configuration
final config = EnvironmentConfig.createLoggerConfig();
print('Logger config: $config');
```

This comprehensive logging system provides full visibility into the authentication process, enabling better monitoring, debugging, and user experience optimization.
