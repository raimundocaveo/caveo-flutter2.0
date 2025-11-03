import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart';

/// Simplified configuration for authentication monitoring with Datadog
/// Uses only the confirmed working Datadog Flutter API methods
class AuthMonitoringConfig {
  /// Authentication-specific RUM configuration
  static DatadogRumConfiguration get rumConfiguration =>
      DatadogRumConfiguration(
        applicationId: 'your_app_id', // Replace with your actual app ID
      );

  /// Authentication-specific logging configuration
  static DatadogLoggingConfiguration get loggingConfiguration =>
      DatadogLoggingConfiguration();

  /// Get the complete Datadog configuration for authentication
  static DatadogConfiguration get datadogConfiguration => DatadogConfiguration(
        clientToken:
            'your_client_token', // Replace with your actual client token
        env: 'production', // or 'staging', 'development'
        site: DatadogSite.us1,
        nativeCrashReportEnabled: true,
        loggingConfiguration: loggingConfiguration,
        rumConfiguration: rumConfiguration,
        firstPartyHosts: [
          'your-api-domain.com'
        ], // Replace with your API domain
      );
}
