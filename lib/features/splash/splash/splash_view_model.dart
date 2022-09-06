import 'dart:io';

import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../shared/services/auth_service.dart';
import '../../../shared/services/storage_service.dart';
import '../../../support/utils/constants.dart';
import '../use_cases/force_update_use_case.dart';
import 'splash_view_controller.dart';

enum AppState { authenticated, isFirstAccess, needToSignIn, needToUpdate }

class SplashViewModel extends SplashProtocol {
  ForceUpdateUseCaseProtocol forceUpdateUseCase;

  SplashViewModel({@required this.forceUpdateUseCase});

  @override
  void updateToNewerVersion() {
    final storeLink = Platform.isAndroid ? Constants.playStore : Constants.appStore;

    launchUrl(Uri.parse(storeLink));
  }

  @override
  void verifyAppState(BuildContext context) {
    PackageInfo.fromPlatform().then((info) {
      forceUpdateUseCase.execute(
        success: (minimumVersion) {
          final currentVersion = info.version;
          final isRequired = minimumVersion.isRequired;
          final needToUpdate = isRequired && _parseInt(currentVersion) < _parseInt(minimumVersion.versionNumber);

          if (needToUpdate) {
            onSuccessVerifyAppState?.call(AppState.needToUpdate);
          } else {
            _verifyIfUserIsAuthenticated(context);
          }
        },
        failure: (error) {
          _verifyIfUserIsAuthenticated(context);
        },
      );
    });
  }

  int _parseInt(String version) {
    return int.parse(version.replaceAll('.', ''));
  }

  void _verifyIfIsFirstAccess(BuildContext context) {
    final storage = context.read<StorageService>();

    storage.getValue(key: 'is_first_access').then((isFirstAccess) {
      if (isFirstAccess ?? true) {
        onSuccessVerifyAppState?.call(AppState.isFirstAccess);
      } else {
        onSuccessVerifyAppState?.call(AppState.needToSignIn);
      }
    });
  }

  void _verifyIfUserIsAuthenticated(BuildContext context) {
    final authService = context.read<AuthService>();

    authService.isAuthenticated().then((isAuthenticated) {
      if (isAuthenticated ?? false) {
        onSuccessVerifyAppState?.call(AppState.authenticated);
      } else {
        _verifyIfIsFirstAccess(context);
      }
    });
  }
}
