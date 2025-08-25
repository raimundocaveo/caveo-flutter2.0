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
  Future<void> verifyIfHasSession(BuildContext context) async {
    Timer(const Duration(seconds: 1, milliseconds: 500), () async {
      await sessionManager.verifySession();

      ForceUpdate.instance.verifyVersion(
        success: () async {
          await TrackingHandler.initTrackingRequest(context);

          if (!context.mounted) return;

          if (!sessionManager.hasSession) {
            await _verifyIfIsFirstAccess(context);
            return;
          }

          await onHasSession?.call();
        },
        failure: () async {
          await goToConnectionState?.call();
        },
      );
    });
  }

  Future<void> _verifyIfIsFirstAccess(BuildContext context) async {
    try {
      final storage = context.read<StorageService>();

      final firstAccess = await storage.getSecureValue(
        key: Constants.isFirstAccessKeyStorage,
      );

      if (firstAccess == 'true') {
        await goToOnboarding?.call();
        return;
      }

      await onHasNotSession?.call();
    } on Exception {
      await onHasNotSession?.call();
    }
  }

  @override
  Future<bool> verifyIfHasTerms() async {
    var hasTerms = false;

    try {
      final terms = await termsRepository.getTerms();

      final data = terms.getOrThrow();

      if (data.terms.isNotEmpty) {
        hasTerms = true;
      }

      return hasTerms;
    } on Exception catch (e, s) {
      debugPrint('error: $e');

      debugPrint('stack trace: $s');

      return hasTerms;
    }
  }
}
