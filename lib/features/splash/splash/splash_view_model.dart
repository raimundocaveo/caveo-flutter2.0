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
        ForceUpdate.instance.verifyVersion(
          success: () {
            if (sessionManager.hasSession) {
              onHasSession?.call();
            } else {
              _verifyIfIsFirstAccess(context);
            }
          },
          failure: () {
            // TODO : Navegar para tela de falha em conexão
          },
        );
      });
    });
  }

  void _verifyIfIsFirstAccess(BuildContext context) {
    final storage = context.read<StorageService>();

    storage.getSecureValue(key: Constants.isFirstAccessKeyStorage).then((isFirstAccess) {
      final verification = isFirstAccess ?? 'true';

      if (verification == 'true') {
        goToOnboarding?.call();
      } else {
        onHasNotSession?.call();
      }
    });
  }
}
