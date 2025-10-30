import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart';

import '../../config/config_provider.dart';

class DatadogConfig {
  static DatadogConfiguration _datadogConfiguration() {
    return DatadogConfiguration(
      clientToken: ConfigProvider.instance.datadogClientToken,
      env: ConfigProvider.instance.env.name,
      site: DatadogSite.us1,
      nativeCrashReportEnabled: true,
      loggingConfiguration: DatadogLoggingConfiguration(),
    );
  }

  static DatadogConfiguration get configuration => _datadogConfiguration();
}
