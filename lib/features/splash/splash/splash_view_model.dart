import 'dart:async';

import 'package:flutter/cupertino.dart';

import 'package:provider/provider.dart';

import '../../../shared/services/storage_service.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/force_update.dart';
import '../../../support/utils/session_manager.dart';
import '../../../support/utils/tracking_handler.dart';
import '../../terms/repositories/terms_repository.dart';
import 'splash_view_controller.dart';

class SplashViewModel extends SplashProtocol {
  final SessionManagerProtocol sessionManager;

  late final TermsRepository termsRepository;

  SplashViewModel({
    required this.sessionManager,
    required this.termsRepository,
  });

  @override
  void verifyIfHasSession(BuildContext context) {
    Timer(const Duration(milliseconds: 1500), () {
      sessionManager.verifySession().whenComplete(() async {
        Navigator.pushNamed(context, '/home');
        return;
        ForceUpdate.instance.verifyVersion(
          success: () async {
            await TrackingHandler.initTrackingRequest(context);

            if (!context.mounted) return;

            if (sessionManager.hasSession) {
              await onHasSession?.call();
            } else {
              await _verifyIfIsFirstAccess(context);
            }
          },
          failure: () async {
            await goToConnectionState?.call();
          },
        );
      });
    });
  }

  Future<void> _verifyIfIsFirstAccess(BuildContext context) async {
    final storage = context.read<StorageService>();

    await storage
        .getSecureValue(key: Constants.isFirstAccessKeyStorage)
        .then((isFirstAccess) async {
      final verification = isFirstAccess ?? 'true';

      if (verification == 'true') {
        await goToOnboarding?.call();
      } else {
        await onHasNotSession?.call();
      }
    });
  }

  @override
  Future<bool> verifyIfHasTerms() async {
    final terms = await termsRepository.getTerms();

    final data = terms.getOrThrow();

    if (data.terms.isNotEmpty) {
      return true;
    }

    return false;
  }
}
