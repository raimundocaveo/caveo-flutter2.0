import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../../../shared/services/storage_service.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/force_update.dart';
import '../../../support/utils/session_manager.dart';
import 'splash_view_controller.dart';

class SplashViewModel extends SplashProtocol {
  final SessionManagerProtocol sessionManager;

  SplashViewModel({required this.sessionManager});

  @override
  void verifyIfHasSession(BuildContext context) {
    Timer(const Duration(milliseconds: 1500), () {
      sessionManager.verifySession().whenComplete(() {
        if (sessionManager.hasSession) {
          onHasSession?.call();
        } else {
          _verifyIfIsFirstAccess(context);
        }

        ForceUpdate.instance.verifyVersion();
      });
    });
  }

  void _verifyIfIsFirstAccess(BuildContext context) {
    final storage = context.read<StorageService>();

    storage.getValue(key: Constants.isFirstAccessKeyStorage).then((isFirstAccess) {
      if (isFirstAccess ?? true) {
        onTapOnboarding?.call();
      } else {
        onHasNotSession?.call();
      }
    });
  }
}
