import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../home/home_factory.dart';
import '../banking_factory.dart';
import '../models/pix_claim_status.dart';

class PixClaimViewModel extends ChangeNotifier {
  PixClaimViewModel();

  final LoadingNotifier loadingNotifier = LoadingNotifier();

  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  bool get isClaimPixLoading => loadingNotifier.getLoadingState('claim_pix_loader');

  PixClaimStatusEnum _pixClaimStatus = PixClaimStatusEnum.not_initialized;

  PixClaimStatusEnum get pixClaimStatus => _pixClaimStatus;

  Future<void> loadContent() async {
    loadingNotifier.setLoadingState('page_loader', true);

    await Future.delayed(const Duration(seconds: 2));

    loadingNotifier.setLoadingState('page_loader', false);
  }

  Future<void> startPixClaim(BuildContext context) async {
    loadingNotifier.setLoadingState('claim_pix_loader', true);

    await Future.delayed(const Duration(seconds: 2));

    _pixClaimStatus = PixClaimStatusEnum.pending;

    loadingNotifier.setLoadingState('claim_pix_loader', false);

    await Future.delayed(const Duration(seconds: 5));

    debugPrint('Navigating to account details...');

    if(!context.mounted) return;

    debugPrint('Context is mounted, navigating to account details...');

    await Navigator.of(context).pushNamedAndRemoveUntil(
      BankingFactory.accountDetailsRoute,
      (route) => HomeFactory.route == route.settings.name, 
    );
  }
}
