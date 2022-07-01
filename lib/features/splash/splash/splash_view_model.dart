import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/services/storage_service.dart';
import '../use_cases/force_update_use_case.dart';
import 'splash_view_controller.dart';

class SplashViewModel extends SplashProtocol {
  ForceUpdateUseCaseProtocol useCase;

  SplashViewModel({@required this.useCase});

  @override
  Future<void> verifyVersion(BuildContext context) async {
    final storage = Provider.of<StorageService>(context, listen: false);
    final String versionDevice = await storage.getValue(key: 'version');
    String versionApi;

    useCase.execute(
      success: (result) {
        versionApi = result.version;
        if (versionApi == versionDevice) onGetUpdateVersion(true);
        onGetUpdateVersion(false);
      },
      failure: (error) {
        onFailureVersion?.call(error);
      },
    );
  }

  @override
  Future<void> verifyFirstAcess(BuildContext context) async {
    final storage = Provider.of<StorageService>(context, listen: false);
    final bool showed = await storage.getValue(key: 'onboard_showed');
    onGetIsFirstAccess(showed);
  }
}
