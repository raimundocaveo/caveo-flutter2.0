import 'dart:async';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/components/privacy_policy.dart';
import '../../../support/utils/localize.dart';
import '../../home/home_factory.dart';
import '../banking_factory.dart';
import '../use_cases/get_bank_account_status_use_case.dart';

class OnboardingBankingViewModel extends ChangeNotifier {
  OnboardingBankingViewModel();

  final LoadingNotifier loadingNotifier = LoadingNotifier();

  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  bool get isAccountOpeningLoading => loadingNotifier.getLoadingState('account_opening_loader');

  BankAccountStatusEnum _bankingAccountStatus = BankAccountStatusEnum.notFound;

  BankAccountStatusEnum get bankingAccountStatus => _bankingAccountStatus;

  Future<BankAccountStatusEnum> getBankAccountStatus() async {
    try {
      final bankAccountRoutes = BankingRoutes();
      final response = await GetBankAccountStatusUseCase(routes: bankAccountRoutes).execute();
      return response.status;
    } on Exception catch (e, stackTrace) {
      debugPrint('Error while getting bank account status: $e');

      if (e is DioException && e.response?.statusCode == 404) {
        return BankAccountStatusEnum.notFound;
      }

      await Sentry.captureException(e, stackTrace: stackTrace);
      return BankAccountStatusEnum.error;
    } finally {
      notifyListeners();
    }
  }

  Future<void> loadContent() async {
    loadingNotifier.setLoadingState('page_loader', true);

    final accountStatus = await getBankAccountStatus();
    _bankingAccountStatus = accountStatus;

    loadingNotifier.setLoadingState('page_loader', false);
  }
  

  Future<void> startAccountOpening(BuildContext context) async {
    loadingNotifier.setLoadingState('account_opening_loader', true);

    switch (_bankingAccountStatus) {
      case BankAccountStatusEnum.pendingContractSign:
        if(!context.mounted) return;
        await showTermsOfServiceModal(context, () => confirmContractSign(context));
        break;
      case BankAccountStatusEnum.pendingFaceRecognition:
        if(!context.mounted) return;
        await showFaceRecognition(context, confirmFaceRecognition);
        break;
      default:
        break;
    }

    loadingNotifier.setLoadingState('account_opening_loader', false);  
  }
  

  Future<void> showTermsOfServiceModal(BuildContext context, AsyncCallback onComplete) async {
    debugPrint('Showing terms of service modal');
    return await showModalBottomSheet(
      context: context,
      enableDrag: false,
      isDismissible: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      builder: (ctx) => PopScope(
        onPopInvoked: (didPop) {},
        child: PrivacyPolicy(
          icon: Icons.verified_user,
          title: Localize.instance.l10n.termsOfUsePrivacyPolicyTitle,
          onComplete: onComplete,
        ),
      ),
    );
  }

  Future<void> confirmContractSign(BuildContext context) async {
    debugPrint('User confirmed contract sign');
    await showFaceRecognition(context, confirmFaceRecognition);
  }

  Future<void> confirmFaceRecognition() async {
    debugPrint('User confirmed face recognition');

    _bankingAccountStatus = BankAccountStatusEnum.pending;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 5));

    _bankingAccountStatus = BankAccountStatusEnum.active;
    notifyListeners();
  }

  Future<void> showFaceRecognition(BuildContext context, AsyncCallback onComplete) async {
    debugPrint('Showing face recognition');
    await Future.delayed(const Duration(seconds: 5));
    await onComplete.call();
  }

  Future<void> onActiveAccountPressed(BuildContext context) async {
    // verify if user has already created the pix account key
    // if not, show the pix account creation screen
    // else, show the account details screen

    // we should do math.random() to simulate the creation of the pix account key
    final random = Random().nextInt(2);

    if (random == 0) {
      await Navigator.of(context).pushNamedAndRemoveUntil(
        BankingFactory.pixClaimRoute,
        (route) => HomeFactory.route == route.settings.name, 
      );
    } else {
      await Navigator.of(context).pushNamedAndRemoveUntil(
        BankingFactory.accountDetailsRoute,
        (route) => HomeFactory.route == route.settings.name, 
      );
    }
  }
}
