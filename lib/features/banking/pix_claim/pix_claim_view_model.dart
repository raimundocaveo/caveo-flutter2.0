import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import '../../../api/routes/banking_routes.dart';
import '../../../api/routes/profile_routes.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../home/home_factory.dart';
import '../banking_factory.dart';
import '../models/pix_claim_status.dart';
import '../use_cases/get_pix_claim_status_use_case.dart';
import '../use_cases/get_user_profile_use_case.dart';
import '../use_cases/start_pix_claim_use_case.dart';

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

    final status = await getPixClaimStatus();
    _pixClaimStatus = status;

    loadingNotifier.setLoadingState('page_loader', false);
  }

  Future<PixClaimStatusEnum> getPixClaimStatus() async {
    try {
      final bankAccountRoutes = BankingRoutes();
      return await GetPixClaimStatusUseCaseUseCase(routes: bankAccountRoutes).execute();
    } on DioException catch (e, stackTrace) {
      if (e.response?.statusCode == 404) {
        return PixClaimStatusEnum.not_initialized;
      }

      await Sentry.captureException(e, stackTrace: stackTrace);
      return PixClaimStatusEnum.failed;
    }
  }

  Future<String?> getDocumentNumber() async {
    try {
      final userInfo = await GetUserProfileUseCase(routes: ProfileRoutes()).execute();
      return userInfo.enterprises?.first.documentNumber;
    } on DioException catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
      return null;
    }
  }

  Future<void> startPixClaim(BuildContext context) async {
    // loadingNotifier.setLoadingState('claim_pix_loader', true);

    // final documentNumber = await getDocumentNumber();
    
    // if(documentNumber == null) {
    //   debugPrint('Document number is empty');
    //   return;
    // }

    // try {
    //   await StartPixClaimUseCaseUseCase(routes: BankingRoutes()).execute(pixCnpjKey: documentNumber);
    //   _pixClaimStatus = PixClaimStatusEnum.pending_confirmation;
    // } on DioException catch (e, stackTrace) {
    //   debugPrint('Error while starting pix claim: $e');
    //   await Sentry.captureException(e, stackTrace: stackTrace);
    // } finally {
    //   loadingNotifier.setLoadingState('claim_pix_loader', false);
    // }

    await Future.delayed(const Duration(seconds: 2));

    _pixClaimStatus = PixClaimStatusEnum.pending_confirmation;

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
