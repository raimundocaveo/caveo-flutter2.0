import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../api/routes/force_update_routes.dart';
import '../../config/router/app_router.dart';
import '../../config/router/routes/auth_routes.dart';
import '../../features/force_update/use_cases/get_minimum_version_use_case.dart';
import '../../models/minimum_version.dart';

abstract class ForceUpdateProtocol {
  void verifyVersion({required void Function()? success, required void Function()? failure});
}

class ForceUpdate extends ForceUpdateProtocol {
  static final ForceUpdateProtocol instance = ForceUpdate._();

  ForceUpdate._();

  @override
  void verifyVersion({required void Function()? success, required void Function()? failure}) {
    final ForceUpdateRoutesProtocol routes = ForceUpdateRoutes();
    final GetMinimumVersionUseCaseProtocol getMinimumVersion = GetMinimumVersionUseCase(routes: routes);

    PackageInfo.fromPlatform().then((currentVersion) {
      getMinimumVersion.execute(
        success: (minimumVersion) {
          if (_isValidVersion(minimumVersion, currentVersion)) {
            success?.call();
            return;
          }

          final context = AppRouter.currentContext;
          if (context != null) {
            const ForceUpdateRoute().go(context);
          }
        },
        failure: (_) {
          failure?.call();
        },
      );
    });
  }

  int _parseInt(String version) {
    if (version.isEmpty) return 0;

    return int.parse(version.replaceAll('.', ''));
  }

  bool _isValidVersion(MinimumVersion minimumVersion, PackageInfo currentVersion) {
    final actualVersion = _currentVersion(currentVersion.version);

    return _parseInt(actualVersion) >= _parseInt(minimumVersion.versionNumber);
  }

  String _currentVersion(String actualVersion) {
    if (kDebugMode) return actualVersion.split('-').first;

    return actualVersion;
  }
}
